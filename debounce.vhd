-- debounce.vhd: Button debouncer for N inputs
-- clean : Debounced button level ('1' = pressed regardless of active polarity)
-- press : Single-clock pulse asserted on button press edge
library ieee;
use ieee.std_logic_1164.all;

entity debounce is
  generic (
    N          : integer := 4;
    CLK_HZ     : integer := 50_000_000;
    MS         : integer := 10;
    ACTIVE_LOW : boolean := true      -- Kit pushbuttons (KEY) read '0' when pressed
  );
  port (
    clk   : in  std_logic;
    rst   : in  std_logic;
    raw   : in  std_logic_vector(N - 1 downto 0);
    clean : out std_logic_vector(N - 1 downto 0);
    press : out std_logic_vector(N - 1 downto 0)
  );
end entity;

architecture rtl of debounce is
  constant LIMIT : integer := (CLK_HZ / 1000) * MS;
  type cnt_arr is array (0 to N - 1) of integer range 0 to LIMIT;
  signal cnt    : cnt_arr := (others => 0);
  signal s0, s1 : std_logic_vector(N - 1 downto 0) := (others => '0');
  signal stable : std_logic_vector(N - 1 downto 0) := (others => '0');
  signal prev   : std_logic_vector(N - 1 downto 0) := (others => '0');
begin
  clean <= stable;

  process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        s0     <= (others => '0');
        s1     <= (others => '0');
        stable <= (others => '0');
        prev   <= (others => '0');
        cnt    <= (others => 0);
        press  <= (others => '0');
      else
        -- Two-stage synchronizer with polarity normalization
        if ACTIVE_LOW then
          s0 <= not raw;
        else
          s0 <= raw;
        end if;
        s1 <= s0;

        for i in 0 to N - 1 loop
          if s1(i) = stable(i) then
            cnt(i) <= 0;
          elsif cnt(i) >= LIMIT - 1 then
            stable(i) <= s1(i);
            cnt(i)    <= 0;
          else
            cnt(i) <= cnt(i) + 1;
          end if;
        end loop;

        prev  <= stable;
        press <= stable and (not prev);
      end if;
    end if;
  end process;
end architecture;