-- tb_lcd_controller.vhd: Testbench that captures LCD writes and verifies outputs
-- Uses CLK_HZ = 1 MHz so simulation completes quickly (delays scale automatically).
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_lcd_controller is
end entity;

architecture sim of tb_lcd_controller is
  signal clk, rst, wr, busy, done : std_logic := '0';
  signal msg   : std_logic_vector(3 downto 0) := (others => '0');
  signal angle : std_logic_vector(15 downto 0) := (others => '0');
  signal dist  : std_logic_vector(15 downto 0) := (others => '0');
  signal lcd_data : std_logic_vector(7 downto 0);
  signal rs, rw, en, lon, blon : std_logic;
  signal buf : string(1 to 32) := (others => '.');
  signal sim_end : boolean := false;
  signal init_cmds : integer := 0;
begin
  clk <= not clk after 500 ns when not sim_end else clk;

  dut : entity work.lcd_controller
    generic map (CLK_HZ => 1_000_000)
    port map (clk => clk, rst => rst, lcd_wr => wr, lcd_msg => msg,
              angle => angle, dist => dist, busy => busy, done => done,
              lcd_data => lcd_data, lcd_rs => rs, lcd_rw => rw, lcd_en => en,
              lcd_on => lon, lcd_blon => blon);

  -- Simulated HD44780 LCD model: latches data/commands on falling edge of EN
  lcd_model : process(en)
    variable pos : integer range 0 to 32 := 0;
  begin
    if falling_edge(en) then
      if rs = '0' then
        if lcd_data = x"80" then
          pos := 0;
        elsif lcd_data = x"C0" then
          pos := 16;
        else
          init_cmds <= init_cmds + 1;
        end if;
      else
        if pos < 32 then
          buf(pos + 1) <= character'val(to_integer(unsigned(lcd_data)));
          pos := pos + 1;
        end if;
      end if;
    end if;
  end process;

  stim : process
    procedure show(m : std_logic_vector(3 downto 0); a, d : integer) is
    begin
      wait until rising_edge(clk) and busy = '0';
      msg   <= m;
      angle <= std_logic_vector(to_unsigned(a, 16));
      dist  <= std_logic_vector(to_unsigned(d, 16));
      wr    <= '1';
      wait until rising_edge(clk);
      wr    <= '0';
      wait until rising_edge(clk) and done = '1';
      wait for 5 us;
    end procedure;
  begin
    rst <= '1';
    wait for 5 us;
    rst <= '0';

    assert busy = '1' report "busy must be 1 during init" severity error;

    -- 1) INTRUDER! 45 - 23cm
    show(x"2", 45, 23);
    report "L1: [" & buf(1 to 16) & "]";
    report "L2: [" & buf(17 to 32) & "]";
    assert buf(1 to 9) = "INTRUDER!" report "FAIL: INTRUDER line1" severity error;
    assert buf(17 to 20) = "ANG:" and buf(21 to 23) = "045"
      report "FAIL: angle digits" severity error;
    assert buf(28 to 30) = "023" report "FAIL: dist digits" severity error;

    -- 2) Sensor FAIL
    show(x"3", 0, 0);
    report "L1: [" & buf(1 to 16) & "]";
    assert buf(1 to 11) = "Sensor FAIL" report "FAIL: Sensor FAIL" severity error;

    -- 3) Learning room... 100%
    show(x"0", 0, 100);
    report "L1: [" & buf(1 to 16) & "]";
    report "L2: [" & buf(17 to 32) & "]";
    assert buf(17 to 22) = "Done: " and buf(23 to 25) = "100"
      report "FAIL: learning percent" severity error;

    -- 4) Large value clamped at 999
    show(x"6", 5000, 7);
    assert buf(21 to 23) = "999" report "FAIL: clamp 999" severity error;

    report "Init commands seen (expected 7 incl. clear): " & integer'image(init_cmds);
    report "*** TESTBENCH FINISHED ***";
    sim_end <= true;
    wait;
  end process;
end architecture;