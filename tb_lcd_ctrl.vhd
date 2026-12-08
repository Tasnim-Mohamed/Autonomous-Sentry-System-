-- tb_lcd_ctrl.vhd: Testbench for lcd_ctrl + msg_rom + radar_pkg
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.radar_pkg.all;

entity tb_lcd_ctrl is
end entity tb_lcd_ctrl;

architecture sim of tb_lcd_ctrl is
  signal clk, n_rst, wr, busy, done : std_logic := '0';
  signal msg        : std_logic_vector(3 downto 0) := (others => '0');
  signal show_angle : std_logic_vector(DATA_W - 1 downto 0) := (others => '0');
  signal show_dist  : std_logic_vector(DATA_W - 1 downto 0) := (others => '0');
  signal cycles     : std_logic_vector(DATA_W - 1 downto 0) := (others => '0');
  signal lcd_data   : std_logic_vector(7 downto 0);
  signal rs, rw, en, lon, blon : std_logic;
  signal buf        : string(1 to 32) := (others => '.');
  signal sim_end    : boolean := false;
  signal init_cmds  : integer := 0;
begin
  clk <= not clk after 500 ns when not sim_end else clk;

  dut : entity work.lcd_ctrl
    generic map (CLK_HZ => 1_000_000)
    port map (
      clk        => clk,
      n_rst      => n_rst,
      lcd_wr     => wr,
      lcd_msg    => msg,
      show_angle => show_angle,
      show_dist  => show_dist,
      cycles     => cycles,
      busy       => busy,
      done       => done,
      lcd_data   => lcd_data,
      lcd_rs     => rs,
      lcd_rw     => rw,
      lcd_en     => en,
      lcd_on     => lon,
      lcd_blon   => blon
    );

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
    procedure show_msg(m : std_logic_vector(3 downto 0); a, d, cyc : integer) is
    begin
      wait until rising_edge(clk) and busy = '0';
      msg        <= m;
      show_angle <= std_logic_vector(to_unsigned(a, DATA_W));
      show_dist  <= std_logic_vector(to_unsigned(d, DATA_W));
      cycles     <= std_logic_vector(to_unsigned(cyc, DATA_W));
      wr         <= '1';
      wait until rising_edge(clk);
      wr         <= '0';
      wait until rising_edge(clk) and done = '1';
      wait for 5 us;
    end procedure;
  begin
    n_rst <= '0';
    wait for 5 us;
    n_rst <= '1';

    assert busy = '1' report "busy must be 1 during init" severity error;

    show_msg(MSG_INTRUDER, 45, 23, 120);
    assert buf(1 to 15) = "Object detected" report "FAIL: intruder line1" severity error;
    assert buf(19 to 21) = "045" report "FAIL: angle digits" severity error;
    assert buf(26 to 28) = "023" report "FAIL: dist digits" severity error;

    show_msg(MSG_SENSOR_FAIL, 0, 0, 10);
    assert buf(1 to 11) = "Sensor FAIL" report "FAIL: sensor fail" severity error;

    show_msg(MSG_LEARNING, 12, 100, 50);
    assert buf(1 to 13) = "Learning room" report "FAIL: learning line1" severity error;

    show_msg(MSG_INTRUDER, 5000, 7, 200);
    assert buf(19 to 21) = "999" report "FAIL: clamp 999" severity error;

    report "*** TESTBENCH FINISHED ***";
    sim_end <= true;
    wait;
  end process;
end architecture sim;