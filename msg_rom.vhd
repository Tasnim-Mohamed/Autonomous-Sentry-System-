-- msg_rom.vhd: 16x2 LCD message ROM
-- msg : Message ID (0..15)
-- idx : Character index (0..15 = Line 1, 16..31 = Line 2)
-- ch  : Output ASCII/custom character code; codes 01..06 are dynamic digit placeholders:
--       01,02,03 = angle hundreds/tens/units, 04,05,06 = distance hundreds/tens/units
--       (replaced with ASCII digits inside lcd_controller)
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity msg_rom is
  port (
    msg : in  std_logic_vector(3 downto 0);
    idx : in  unsigned(4 downto 0);
    ch  : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of msg_rom is

  -- Pad string to 16 characters with spaces to avoid manual index counting errors
  function pad16(s : string) return string is
    variable r : string(1 to 16) := (others => ' ');
    variable j : integer := 1;
  begin
    for i in s'range loop
      if j <= 16 then
        r(j) := s(i);
      end if;
      j := j + 1;
    end loop;
    return r;
  end function;

  constant DEG : character := character'val(223); -- Degree symbol '°' in HD44780 character set
  constant AH  : character := character'val(1);
  constant AT  : character := character'val(2);
  constant AU  : character := character'val(3);
  constant DH  : character := character'val(4);
  constant DT  : character := character'val(5);
  constant DU  : character := character'val(6);

  type line_arr is array (0 to 15) of string(1 to 16);

  constant LINE1 : line_arr := (
    0      => pad16("Learning room..."),
    1      => pad16("Guarding..."),
    2      => pad16("INTRUDER!"),
    3      => pad16("Sensor FAIL"),
    4      => pad16("DEMO MODE"),
    5      => pad16("Alarm cleared"),
    6      => pad16("TRACKING"),
    7      => pad16("Self-test..."),
    8      => pad16("Enter password"),
    others => pad16(" "));

  constant LINE2 : line_arr := (
    0      => pad16("Done: " & DH & DT & DU & "%"),
    1      => pad16("Area is clear"),
    2      => pad16("ANG:" & AH & AT & AU & DEG & " D:" & DH & DT & DU & "cm"),
    3      => pad16("Check echo wire"),
    4      => pad16("Using DIP dist"),
    5      => pad16("Back to guard"),
    6      => pad16("ANG:" & AH & AT & AU & DEG & " D:" & DH & DT & DU & "cm"),
    7      => pad16(" "),
    8      => pad16("_ _ _ _"),
    others => pad16(" "));

begin
  process(msg, idx)
    variable m : integer range 0 to 15;
    variable i : integer range 0 to 31;
    variable c : character;
  begin
    m := to_integer(unsigned(msg));
    i := to_integer(idx);
    if i < 16 then
      c := LINE1(m)(i + 1);
    else
      c := LINE2(m)(i - 16 + 1);
    end if;
    ch <= std_logic_vector(to_unsigned(character'pos(c), 8));
  end process;
end architecture;