-- lcd_test_top_kit.vhd: Top-level test wrapper for Cyclone IV (EP4CE6E22C8) kit
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.radar_pkg.all;

entity lcd_test_top_kit is
  port (
    FPGA_CLK : in  std_logic;
    RESET    : in  std_logic; -- active-low reset button on kit
    KEY1     : in  std_logic;
    KEY2     : in  std_logic;
    KEY3     : in  std_logic;
    KEY4     : in  std_logic;
    DIP_SW   : in  std_logic_vector(3 downto 0);
    LCD_DATA : out std_logic_vector(7 downto 0);
    LCD_RW   : out std_logic;
    LCD_EN   : out std_logic;
    LCD_RS   : out std_logic;
    LCD_ON   : out std_logic;
    LCD_BLON : out std_logic
  );
end entity lcd_test_top_kit;

architecture rtl of lcd_test_top_kit is
  signal raw_vec   : std_logic_vector(3 downto 0);
  signal key_in    : std_logic_vector(3 downto 0);
  signal key_press : std_logic_vector(3 downto 0);
  signal msg_cnt   : unsigned(3 downto 0) := to_unsigned(1, 4);
  signal req       : std_logic := '1';
  signal wr        : std_logic := '0';
  signal busy      : std_logic;
  signal done      : std_logic;
  signal dist_vec  : std_logic_vector(DATA_W - 1 downto 0);
begin
  raw_vec  <= KEY4 & KEY3 & KEY2 & KEY1;
  dist_vec <= std_logic_vector(resize(unsigned(DIP_SW), DATA_W));

  u_db : entity work.key_debounce
    generic map (
      N          => 4,
      CLK_HZ     => CLK_FREQ,
      MS         => 10,
      ACTIVE_LOW => true
    )
    port map (
      clk       => FPGA_CLK,
      n_rst     => RESET,
      raw       => raw_vec,
      key_in    => key_in,
      key_press => key_press
    );

  u_lcd : entity work.lcd_ctrl
    generic map (
      CLK_HZ => CLK_FREQ
    )
    port map (
      clk        => FPGA_CLK,
      n_rst      => RESET,
      lcd_wr     => wr,
      lcd_msg    => std_logic_vector(msg_cnt),
      show_angle => std_logic_vector(to_unsigned(45, DATA_W)),
      show_dist  => dist_vec,
      cycles     => (others => '0'),
      busy       => busy,
      done       => done,
      lcd_data   => LCD_DATA,
      lcd_rs     => LCD_RS,
      lcd_rw     => LCD_RW,
      lcd_en     => LCD_EN,
      lcd_on     => LCD_ON,
      lcd_blon   => LCD_BLON
    );

  process(FPGA_CLK)
  begin
    if rising_edge(FPGA_CLK) then
      wr <= '0';
      if RESET = '0' then
        msg_cnt <= to_unsigned(1, 4);
        req     <= '1';
      else
        if key_press(0) = '1' then
          if msg_cnt = to_unsigned(7, 4) then
            msg_cnt <= to_unsigned(1, 4);
          else
            msg_cnt <= msg_cnt + 1;
          end if;
          req <= '1';
        elsif key_press(1) = '1' then
          req <= '1';
        end if;

        if req = '1' and busy = '0' and wr = '0' then
          wr  <= '1';
          req <= '0';
        end if;
      end if;
    end if;
  end process;
end architecture rtl;