-- lcd_ctrl.vhd: HD44780 16x2 (8-bit mode) LCD controller
-- Uses active-low n_rst and synchronous clk (50 MHz default)
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.radar_pkg.all;

entity lcd_ctrl is
  generic (
    CLK_HZ : integer := CLK_FREQ
  );
  port (
    clk        : in  std_logic;
    n_rst      : in  std_logic; -- active-low reset
    -- Datapath / Control interface
    lcd_wr     : in  std_logic;
    lcd_msg    : in  std_logic_vector(3 downto 0);
    show_angle : in  std_logic_vector(DATA_W - 1 downto 0);
    show_dist  : in  std_logic_vector(DATA_W - 1 downto 0);
    cycles     : in  std_logic_vector(DATA_W - 1 downto 0);
    busy       : out std_logic;
    done       : out std_logic;
    -- LCD physical pins
    lcd_rs     : out std_logic;
    lcd_rw     : out std_logic;
    lcd_en     : out std_logic;
    lcd_data   : out std_logic_vector(7 downto 0);
    lcd_on     : out std_logic;
    lcd_blon   : out std_logic
  );
end entity lcd_ctrl;

architecture rtl of lcd_ctrl is

  constant US      : integer := CLK_HZ / 1_000_000;
  constant T_POWER : integer := 50_000 * US;
  constant T_SETUP : integer := 4;
  constant T_EHIGH : integer := US + 1;
  constant D_3MS   : integer := 3_000 * US;
  constant D_5MS   : integer := 5_000 * US;
  constant D_200US : integer := 200 * US;
  constant D_50US  : integer := 50 * US;

  type state_t is (ST_POWER, ST_LOAD, ST_SETUP, ST_EHIGH, ST_WAIT, ST_NEXT, ST_IDLE);
  signal state   : state_t := ST_POWER;

  signal cnt     : integer range 0 to 2**24 - 1 := 0;
  signal delay_r : integer range 0 to 2**24 - 1 := 0;
  signal step    : integer range 0 to 40 := 0;
  signal in_init : std_logic := '1';

  signal rs_r    : std_logic := '0';
  signal en_r    : std_logic := '0';
  signal data_r  : std_logic_vector(7 downto 0) := (others => '0');

  signal msg_l    : std_logic_vector(3 downto 0) := (others => '0');
  signal ang_i    : integer range 0 to 999 := 0;
  signal dist_i   : integer range 0 to 999 := 0;
  signal cycles_l : std_logic_vector(DATA_W - 1 downto 0) := (others => '0');

  signal rom_idx : unsigned(4 downto 0);
  signal rom_ch  : std_logic_vector(7 downto 0);
  signal tx_char : std_logic_vector(7 downto 0);

  function dig(n : integer) return std_logic_vector is
  begin
    return std_logic_vector(to_unsigned(48 + n, 8));
  end function;

begin

  lcd_rw   <= '0';
  lcd_on   <= '1';
  lcd_blon <= '1';
  lcd_rs   <= rs_r;
  lcd_en   <= en_r;
  lcd_data <= data_r;
  busy     <= '0' when state = ST_IDLE else '1';

  rom_idx <= to_unsigned(step - 1, 5) when (step >= 1 and step <= 16) else
             to_unsigned(step - 2, 5) when (step >= 18 and step <= 33) else
             (others => '0');

  u_rom : entity work.msg_rom
    port map (
      msg => msg_l,
      idx => rom_idx,
      ch  => rom_ch
    );

  tx_char <= dig(ang_i / 100)          when rom_ch = x"01" else
             dig((ang_i / 10) mod 10)  when rom_ch = x"02" else
             dig(ang_i mod 10)         when rom_ch = x"03" else
             dig(dist_i / 100)         when rom_ch = x"04" else
             dig((dist_i / 10) mod 10) when rom_ch = x"05" else
             dig(dist_i mod 10)        when rom_ch = x"06" else
             rom_ch;

  process(clk)
    variable a, d : integer;
  begin
    if rising_edge(clk) then
      done <= '0';

      if n_rst = '0' then
        state    <= ST_POWER;
        cnt      <= 0;
        delay_r  <= 0;
        step     <= 0;
        in_init  <= '1';
        en_r     <= '0';
        rs_r     <= '0';
        data_r   <= (others => '0');
        msg_l    <= (others => '0');
        ang_i    <= 0;
        dist_i   <= 0;
        cycles_l <= (others => '0');
      else
        case state is

          when ST_POWER =>
            if cnt = T_POWER then
              cnt   <= 0;
              step  <= 0;
              state <= ST_LOAD;
            else
              cnt <= cnt + 1;
            end if;

          when ST_LOAD =>
            cnt   <= 0;
            state <= ST_SETUP;
            if in_init = '1' then
              rs_r <= '0';
              case step is
                when 0      => data_r <= x"38"; delay_r <= D_5MS;
                when 1      => data_r <= x"38"; delay_r <= D_200US;
                when 2      => data_r <= x"38"; delay_r <= D_200US;
                when 3      => data_r <= x"38"; delay_r <= D_200US;
                when 4      => data_r <= x"0C"; delay_r <= D_50US;
                when 5      => data_r <= x"01"; delay_r <= D_3MS;
                when others => data_r <= x"06"; delay_r <= D_50US;
              end case;
            else
              delay_r <= D_50US;
              if step = 0 then
                rs_r   <= '0';
                data_r <= x"80";
              elsif step = 17 then
                rs_r   <= '0';
                data_r <= x"C0";
              else
                rs_r   <= '1';
                data_r <= tx_char;
              end if;
            end if;

          when ST_SETUP =>
            if cnt = T_SETUP then
              en_r  <= '1';
              cnt   <= 0;
              state <= ST_EHIGH;
            else
              cnt <= cnt + 1;
            end if;

          when ST_EHIGH =>
            if cnt = T_EHIGH then
              en_r  <= '0';
              cnt   <= 0;
              state <= ST_WAIT;
            else
              cnt <= cnt + 1;
            end if;

          when ST_WAIT =>
            if cnt = delay_r then
              cnt   <= 0;
              state <= ST_NEXT;
            else
              cnt <= cnt + 1;
            end if;

          when ST_NEXT =>
            if in_init = '1' then
              if step = 6 then
                in_init <= '0';
                step    <= 0;
                state   <= ST_IDLE;
              else
                step  <= step + 1;
                state <= ST_LOAD;
              end if;
            else
              if step = 33 then
                step  <= 0;
                done  <= '1';
                state <= ST_IDLE;
              else
                step  <= step + 1;
                state <= ST_LOAD;
              end if;
            end if;

          when ST_IDLE =>
            if lcd_wr = '1' then
              msg_l    <= lcd_msg;
              cycles_l <= cycles;
              a := to_integer(unsigned(show_angle));
              d := to_integer(unsigned(show_dist));
              if a > 999 then a := 999; end if;
              if d > 999 then d := 999; end if;
              ang_i  <= a;
              dist_i <= d;
              step   <= 0;
              state  <= ST_LOAD;
            end if;

        end case;
      end if;
    end if;
  end process;

end architecture rtl;