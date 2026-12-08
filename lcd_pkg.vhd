-- lcd_pkg.vhd: Message code constants for the LCD controller (used by Control Unit / microcode)
library ieee;
use ieee.std_logic_1164.all;

package lcd_pkg is
  constant MSG_LEARN    : std_logic_vector(3 downto 0) := x"0"; -- Learning room...  Done: ddd%   (dist = percentage)
  constant MSG_GUARD    : std_logic_vector(3 downto 0) := x"1"; -- Guarding...       Area is clear
  constant MSG_INTRUDER : std_logic_vector(3 downto 0) := x"2"; -- INTRUDER!         ANG:aaa° D:dddcm
  constant MSG_FAIL     : std_logic_vector(3 downto 0) := x"3"; -- Sensor FAIL       Check echo wire
  constant MSG_DEMO     : std_logic_vector(3 downto 0) := x"4"; -- DEMO MODE         Using DIP dist
  constant MSG_CLEARED  : std_logic_vector(3 downto 0) := x"5"; -- Alarm cleared     Back to guard
  constant MSG_TRACK    : std_logic_vector(3 downto 0) := x"6"; -- TRACKING          ANG:aaa° D:dddcm
  constant MSG_SELFTEST : std_logic_vector(3 downto 0) := x"7"; -- Self-test...
  constant MSG_PASSWORD : std_logic_vector(3 downto 0) := x"8"; -- Enter password
end package;