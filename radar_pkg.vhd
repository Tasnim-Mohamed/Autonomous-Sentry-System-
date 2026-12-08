library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package radar_pkg is
  -- Instruction format: [15:12] opcode, [11:0] operand
  constant OP_NOP     : std_logic_vector(3 downto 0) := x"0";
  constant OP_AIM     : std_logic_vector(3 downto 0) := x"1";
  constant OP_MEASURE : std_logic_vector(3 downto 0) := x"2";
  constant OP_STORE   : std_logic_vector(3 downto 0) := x"3";
  constant OP_COMPARE : std_logic_vector(3 downto 0) := x"4";
  constant OP_JDIFF   : std_logic_vector(3 downto 0) := x"5";
  -- x"6" reserved for TRACK if implemented
  constant OP_ALARM   : std_logic_vector(3 downto 0) := x"7";
  constant OP_SHOW    : std_logic_vector(3 downto 0) := x"9";
  constant OP_JMP     : std_logic_vector(3 downto 0) := x"A";
  constant OP_LOOP    : std_logic_vector(3 downto 0) := x"B";
  constant OP_HALT    : std_logic_vector(3 downto 0) := x"F";

  -- ALU operations
  constant ALU_ADD : std_logic_vector(2 downto 0) := "000";
  constant ALU_SUB : std_logic_vector(2 downto 0) := "001";
  constant ALU_ABS : std_logic_vector(2 downto 0) := "010";
  constant ALU_CMP : std_logic_vector(2 downto 0) := "011";

  -- Flag bit indices
  constant FLAG_ZERO     : integer := 0;
  constant FLAG_DIFF     : integer := 1;
  constant FLAG_CNT_ZERO : integer := 2;
  constant FLAG_TEST_OK  : integer := 3;

  -- General constants
  constant DATA_W     : integer := 16;
  constant CLK_FREQ   : integer := 50_000_000;
  constant ANGLE_MIN  : integer := 0;
  constant ANGLE_MAX  : integer := 180;
  constant SCAN_STEP  : integer := 3;
  constant THRESH_DEF : integer := 5;
  constant MAP_SIZE   : integer := 181;

  -- LCD message codes
  constant MSG_LEARNING    : std_logic_vector(3 downto 0) := x"1"; -- Learning room
  constant MSG_GUARDING    : std_logic_vector(3 downto 0) := x"2"; -- Guarding
  constant MSG_INTRUDER    : std_logic_vector(3 downto 0) := x"3"; -- Object detected
  constant MSG_SENSOR_FAIL : std_logic_vector(3 downto 0) := x"4";
  constant MSG_SERVO_FAIL  : std_logic_vector(3 downto 0) := x"5";
  constant MSG_MEM_FAIL    : std_logic_vector(3 downto 0) := x"6";
  constant MSG_SELFTEST_OK : std_logic_vector(3 downto 0) := x"7";
end package radar_pkg;