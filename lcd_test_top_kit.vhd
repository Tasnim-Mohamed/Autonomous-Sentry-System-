-- lcd_test_top_kit.vhd: Top-level test wrapper adapted for Cyclone IV (EP4CE6E22C8) kit
-- Uses pin/signal names matching the board table:
--   FPGA_CLK : 50 MHz clock (Pin 23)
--   RESET    : Reset button (Pin 25) - active-low on board, converted to active-high rst
--   KEY1     : Cycle to next message (0..8) (Pin 88)
--   KEY2     : Re-send current message (useful after changing distance switches) (Pin 89)
--   KEY3,KEY4: Optional extra keys (Pins 90, 91)
--   DIP_SW   : 4-bit distance input (0..15 cm) since 8-bit SW[7:0] is not on this board
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lcd_test_top_kit is
  port (
    FPGA_CLK : in  std_logic;
    RESET    : in  std_logic;
    KEY1     : in  std_logic;
    KEY2     : in  std_logic;
    KEY3     : in  std_logic;
    KEY4     : in  std_logic;
    DIP_SW   : in  std_logic_vector(3 downto 0);
    -- Assign these LCD pins according to your board schematic / LCD 1602 header
    LCD_DATA : out std_logic_vector(7 downto 0);
    LCD_RW   : out std_logic;
    LCD_EN   : out std_logic;
    LCD_RS   : out std_logic;
    LCD_ON   : out std_logic;
    LCD_BLON : out std_logic
  );
end entity;

architecture rtl of lcd_test_top_kit is
  signal rst     : std_logic;
  signal raw_vec : std_logic_vector(3 downto 0);
  signal press   : std_logic_vector(3 downto 0);
  signal clean   : std_logic_vector(3 downto 0);
  signal msg_cnt : unsigned(3 downto 0) := (others => '0');
  signal req     : std_logic := '1';
  signal wr      : std_logic := '0';
  signal busy    : std_logic;
  signal done    : std_logic;
begin
  -- Convert active-low board RESET button to active-high internal reset
  rst <= not RESET;

  -- Pack KEY1..KEY4 into a 4-bit vector for the debouncer
  raw_vec <= KEY4 & KEY3 & KEY2 & KEY1;

  u_db : entity work.debounce
    generic map (
      N          => 4,
      CLK_HZ     => 50_000_000,
      MS         => 10,
      ACTIVE_LOW => true
    )
    port map (
      clk   => FPGA_CLK,
      rst   => rst,
      raw   => raw_vec,
      clean => clean,
      press => press
    );

  u_lcd : entity work.lcd_controller
    generic map (
      CLK_HZ => 50_000_000
    )
    port map (
      clk      => FPGA_CLK,
      rst      => rst,
      lcd_wr   => wr,
      lcd_msg  => std_logic_vector(msg_cnt),
      angle    => x"002D",                  -- Fixed angle = 45 degrees (0x2D)
      dist     => x"000" & DIP_SW,          -- Distance from 4-bit switches (0..15 cm)
      busy     => busy,
      done     => done,
      lcd_data => LCD_DATA,
      lcd_rs   => LCD_RS,
      lcd_rw   => LCD_RW,
      lcd_en   => LCD_EN,
      lcd_on   => LCD_ON,
      lcd_blon => LCD_BLON
    );

  process(FPGA_CLK)
  begin
    if rising_edge(FPGA_CLK) then
      wr <= '0';
      if rst = '1' then
        msg_cnt <= (others => '0');
        req     <= '1';
      else
        -- press(0) corresponds to KEY1 (next message 0..8)
        if press(0) = '1' then
          if msg_cnt = 8 then
            msg_cnt <= (others => '0');
          else
            msg_cnt <= msg_cnt + 1;
          end if;
          req <= '1';
        -- press(1) corresponds to KEY2 (re-write current message)
        elsif press(1) = '1' then
          req <= '1';
        end if;

        if req = '1' and busy = '0' and wr = '0' then
          wr  <= '1';
          req <= '0';
        end if;
      end if;
    end if;
  end process;
end architecture;