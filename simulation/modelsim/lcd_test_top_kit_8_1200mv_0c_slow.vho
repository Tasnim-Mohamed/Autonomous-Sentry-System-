-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "12/08/2026 17:34:28"

-- 
-- Device: Altera EP4CE6E22C8 Package TQFP144
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	key_debounce IS
    PORT (
	clk : IN std_logic;
	n_rst : IN std_logic;
	raw : IN std_logic_vector(3 DOWNTO 0);
	key_in : BUFFER std_logic_vector(3 DOWNTO 0);
	key_press : BUFFER std_logic_vector(3 DOWNTO 0)
	);
END key_debounce;

-- Design Ports Information
-- key_in[0]	=>  Location: PIN_106,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[1]	=>  Location: PIN_80,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[2]	=>  Location: PIN_87,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[3]	=>  Location: PIN_100,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_press[0]	=>  Location: PIN_103,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_press[1]	=>  Location: PIN_85,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_press[2]	=>  Location: PIN_86,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_press[3]	=>  Location: PIN_98,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- n_rst	=>  Location: PIN_99,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- raw[0]	=>  Location: PIN_105,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- raw[1]	=>  Location: PIN_83,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- raw[2]	=>  Location: PIN_84,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- raw[3]	=>  Location: PIN_104,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF key_debounce IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_n_rst : std_logic;
SIGNAL ww_raw : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_key_in : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_key_press : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \key_in[0]~output_o\ : std_logic;
SIGNAL \key_in[1]~output_o\ : std_logic;
SIGNAL \key_in[2]~output_o\ : std_logic;
SIGNAL \key_in[3]~output_o\ : std_logic;
SIGNAL \key_press[0]~output_o\ : std_logic;
SIGNAL \key_press[1]~output_o\ : std_logic;
SIGNAL \key_press[2]~output_o\ : std_logic;
SIGNAL \key_press[3]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \cnt[0][0]~76_combout\ : std_logic;
SIGNAL \n_rst~input_o\ : std_logic;
SIGNAL \raw[0]~input_o\ : std_logic;
SIGNAL \s0~0_combout\ : std_logic;
SIGNAL \s1~0_combout\ : std_logic;
SIGNAL \cnt[0][18]~112_combout\ : std_logic;
SIGNAL \cnt[0][0]~q\ : std_logic;
SIGNAL \cnt[0][0]~77\ : std_logic;
SIGNAL \cnt[0][1]~78_combout\ : std_logic;
SIGNAL \cnt[0][1]~q\ : std_logic;
SIGNAL \cnt[0][1]~79\ : std_logic;
SIGNAL \cnt[0][2]~80_combout\ : std_logic;
SIGNAL \cnt[0][2]~q\ : std_logic;
SIGNAL \cnt[0][2]~81\ : std_logic;
SIGNAL \cnt[0][3]~82_combout\ : std_logic;
SIGNAL \cnt[0][3]~q\ : std_logic;
SIGNAL \cnt[0][3]~83\ : std_logic;
SIGNAL \cnt[0][4]~84_combout\ : std_logic;
SIGNAL \cnt[0][4]~q\ : std_logic;
SIGNAL \cnt[0][4]~85\ : std_logic;
SIGNAL \cnt[0][5]~86_combout\ : std_logic;
SIGNAL \cnt[0][5]~q\ : std_logic;
SIGNAL \cnt[0][5]~87\ : std_logic;
SIGNAL \cnt[0][6]~88_combout\ : std_logic;
SIGNAL \cnt[0][6]~q\ : std_logic;
SIGNAL \cnt[0][6]~89\ : std_logic;
SIGNAL \cnt[0][7]~90_combout\ : std_logic;
SIGNAL \cnt[0][7]~q\ : std_logic;
SIGNAL \cnt[0][7]~91\ : std_logic;
SIGNAL \cnt[0][8]~92_combout\ : std_logic;
SIGNAL \cnt[0][8]~q\ : std_logic;
SIGNAL \cnt[0][8]~93\ : std_logic;
SIGNAL \cnt[0][9]~94_combout\ : std_logic;
SIGNAL \cnt[0][9]~q\ : std_logic;
SIGNAL \cnt[0][9]~95\ : std_logic;
SIGNAL \cnt[0][10]~96_combout\ : std_logic;
SIGNAL \cnt[0][10]~q\ : std_logic;
SIGNAL \cnt[0][10]~97\ : std_logic;
SIGNAL \cnt[0][11]~98_combout\ : std_logic;
SIGNAL \cnt[0][11]~q\ : std_logic;
SIGNAL \cnt[0][11]~99\ : std_logic;
SIGNAL \cnt[0][12]~100_combout\ : std_logic;
SIGNAL \cnt[0][12]~q\ : std_logic;
SIGNAL \cnt[0][12]~101\ : std_logic;
SIGNAL \cnt[0][13]~102_combout\ : std_logic;
SIGNAL \cnt[0][13]~q\ : std_logic;
SIGNAL \cnt[0][13]~103\ : std_logic;
SIGNAL \cnt[0][14]~104_combout\ : std_logic;
SIGNAL \cnt[0][14]~q\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \cnt[0][14]~105\ : std_logic;
SIGNAL \cnt[0][15]~106_combout\ : std_logic;
SIGNAL \cnt[0][15]~q\ : std_logic;
SIGNAL \cnt[0][15]~107\ : std_logic;
SIGNAL \cnt[0][16]~108_combout\ : std_logic;
SIGNAL \cnt[0][16]~q\ : std_logic;
SIGNAL \stable~0_combout\ : std_logic;
SIGNAL \stable~1_combout\ : std_logic;
SIGNAL \cnt[0][16]~109\ : std_logic;
SIGNAL \cnt[0][17]~110_combout\ : std_logic;
SIGNAL \cnt[0][17]~q\ : std_logic;
SIGNAL \cnt[0][17]~111\ : std_logic;
SIGNAL \cnt[0][18]~113_combout\ : std_logic;
SIGNAL \cnt[0][18]~q\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \stable~2_combout\ : std_logic;
SIGNAL \stable~3_combout\ : std_logic;
SIGNAL \cnt[1][0]~115_combout\ : std_logic;
SIGNAL \raw[1]~input_o\ : std_logic;
SIGNAL \s0~1_combout\ : std_logic;
SIGNAL \s1~1_combout\ : std_logic;
SIGNAL \cnt[1][10]~151_combout\ : std_logic;
SIGNAL \cnt[1][0]~q\ : std_logic;
SIGNAL \cnt[1][0]~116\ : std_logic;
SIGNAL \cnt[1][1]~117_combout\ : std_logic;
SIGNAL \cnt[1][1]~q\ : std_logic;
SIGNAL \cnt[1][1]~118\ : std_logic;
SIGNAL \cnt[1][2]~119_combout\ : std_logic;
SIGNAL \cnt[1][2]~q\ : std_logic;
SIGNAL \cnt[1][2]~120\ : std_logic;
SIGNAL \cnt[1][3]~121_combout\ : std_logic;
SIGNAL \cnt[1][3]~q\ : std_logic;
SIGNAL \cnt[1][3]~122\ : std_logic;
SIGNAL \cnt[1][4]~123_combout\ : std_logic;
SIGNAL \cnt[1][4]~q\ : std_logic;
SIGNAL \cnt[1][4]~124\ : std_logic;
SIGNAL \cnt[1][5]~125_combout\ : std_logic;
SIGNAL \cnt[1][5]~q\ : std_logic;
SIGNAL \cnt[1][5]~126\ : std_logic;
SIGNAL \cnt[1][6]~127_combout\ : std_logic;
SIGNAL \cnt[1][6]~q\ : std_logic;
SIGNAL \cnt[1][6]~128\ : std_logic;
SIGNAL \cnt[1][7]~129_combout\ : std_logic;
SIGNAL \cnt[1][7]~q\ : std_logic;
SIGNAL \cnt[1][7]~130\ : std_logic;
SIGNAL \cnt[1][8]~131_combout\ : std_logic;
SIGNAL \cnt[1][8]~q\ : std_logic;
SIGNAL \cnt[1][8]~132\ : std_logic;
SIGNAL \cnt[1][9]~133_combout\ : std_logic;
SIGNAL \cnt[1][9]~q\ : std_logic;
SIGNAL \cnt[1][9]~134\ : std_logic;
SIGNAL \cnt[1][10]~135_combout\ : std_logic;
SIGNAL \cnt[1][10]~q\ : std_logic;
SIGNAL \cnt[1][10]~136\ : std_logic;
SIGNAL \cnt[1][11]~137_combout\ : std_logic;
SIGNAL \cnt[1][11]~q\ : std_logic;
SIGNAL \cnt[1][11]~138\ : std_logic;
SIGNAL \cnt[1][12]~139_combout\ : std_logic;
SIGNAL \cnt[1][12]~q\ : std_logic;
SIGNAL \cnt[1][12]~140\ : std_logic;
SIGNAL \cnt[1][13]~141_combout\ : std_logic;
SIGNAL \cnt[1][13]~q\ : std_logic;
SIGNAL \cnt[1][13]~142\ : std_logic;
SIGNAL \cnt[1][14]~143_combout\ : std_logic;
SIGNAL \cnt[1][14]~q\ : std_logic;
SIGNAL \cnt[1][14]~144\ : std_logic;
SIGNAL \cnt[1][15]~145_combout\ : std_logic;
SIGNAL \cnt[1][15]~q\ : std_logic;
SIGNAL \cnt[1][15]~146\ : std_logic;
SIGNAL \cnt[1][16]~147_combout\ : std_logic;
SIGNAL \cnt[1][16]~q\ : std_logic;
SIGNAL \cnt[1][16]~148\ : std_logic;
SIGNAL \cnt[1][17]~149_combout\ : std_logic;
SIGNAL \cnt[1][17]~q\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \stable~4_combout\ : std_logic;
SIGNAL \stable~5_combout\ : std_logic;
SIGNAL \cnt[1][17]~150\ : std_logic;
SIGNAL \cnt[1][18]~152_combout\ : std_logic;
SIGNAL \cnt[1][18]~q\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \LessThan1~2_combout\ : std_logic;
SIGNAL \LessThan1~3_combout\ : std_logic;
SIGNAL \stable~6_combout\ : std_logic;
SIGNAL \stable~7_combout\ : std_logic;
SIGNAL \raw[2]~input_o\ : std_logic;
SIGNAL \s0~2_combout\ : std_logic;
SIGNAL \s1~2_combout\ : std_logic;
SIGNAL \cnt[2][0]~154_combout\ : std_logic;
SIGNAL \cnt[2][11]~190_combout\ : std_logic;
SIGNAL \cnt[2][0]~q\ : std_logic;
SIGNAL \cnt[2][0]~155\ : std_logic;
SIGNAL \cnt[2][1]~156_combout\ : std_logic;
SIGNAL \cnt[2][1]~q\ : std_logic;
SIGNAL \cnt[2][1]~157\ : std_logic;
SIGNAL \cnt[2][2]~158_combout\ : std_logic;
SIGNAL \cnt[2][2]~q\ : std_logic;
SIGNAL \cnt[2][2]~159\ : std_logic;
SIGNAL \cnt[2][3]~160_combout\ : std_logic;
SIGNAL \cnt[2][3]~q\ : std_logic;
SIGNAL \cnt[2][3]~161\ : std_logic;
SIGNAL \cnt[2][4]~162_combout\ : std_logic;
SIGNAL \cnt[2][4]~q\ : std_logic;
SIGNAL \cnt[2][4]~163\ : std_logic;
SIGNAL \cnt[2][5]~164_combout\ : std_logic;
SIGNAL \cnt[2][5]~q\ : std_logic;
SIGNAL \cnt[2][5]~165\ : std_logic;
SIGNAL \cnt[2][6]~166_combout\ : std_logic;
SIGNAL \cnt[2][6]~q\ : std_logic;
SIGNAL \cnt[2][6]~167\ : std_logic;
SIGNAL \cnt[2][7]~168_combout\ : std_logic;
SIGNAL \cnt[2][7]~q\ : std_logic;
SIGNAL \cnt[2][7]~169\ : std_logic;
SIGNAL \cnt[2][8]~170_combout\ : std_logic;
SIGNAL \cnt[2][8]~q\ : std_logic;
SIGNAL \cnt[2][8]~171\ : std_logic;
SIGNAL \cnt[2][9]~172_combout\ : std_logic;
SIGNAL \cnt[2][9]~q\ : std_logic;
SIGNAL \cnt[2][9]~173\ : std_logic;
SIGNAL \cnt[2][10]~174_combout\ : std_logic;
SIGNAL \cnt[2][10]~q\ : std_logic;
SIGNAL \cnt[2][10]~175\ : std_logic;
SIGNAL \cnt[2][11]~176_combout\ : std_logic;
SIGNAL \cnt[2][11]~q\ : std_logic;
SIGNAL \cnt[2][11]~177\ : std_logic;
SIGNAL \cnt[2][12]~178_combout\ : std_logic;
SIGNAL \cnt[2][12]~q\ : std_logic;
SIGNAL \cnt[2][12]~179\ : std_logic;
SIGNAL \cnt[2][13]~180_combout\ : std_logic;
SIGNAL \cnt[2][13]~q\ : std_logic;
SIGNAL \cnt[2][13]~181\ : std_logic;
SIGNAL \cnt[2][14]~182_combout\ : std_logic;
SIGNAL \cnt[2][14]~q\ : std_logic;
SIGNAL \cnt[2][14]~183\ : std_logic;
SIGNAL \cnt[2][15]~184_combout\ : std_logic;
SIGNAL \cnt[2][15]~q\ : std_logic;
SIGNAL \cnt[2][15]~185\ : std_logic;
SIGNAL \cnt[2][16]~186_combout\ : std_logic;
SIGNAL \cnt[2][16]~q\ : std_logic;
SIGNAL \cnt[2][16]~187\ : std_logic;
SIGNAL \cnt[2][17]~188_combout\ : std_logic;
SIGNAL \cnt[2][17]~q\ : std_logic;
SIGNAL \cnt[2][17]~189\ : std_logic;
SIGNAL \cnt[2][18]~191_combout\ : std_logic;
SIGNAL \cnt[2][18]~q\ : std_logic;
SIGNAL \LessThan2~0_combout\ : std_logic;
SIGNAL \stable~8_combout\ : std_logic;
SIGNAL \stable~9_combout\ : std_logic;
SIGNAL \LessThan2~1_combout\ : std_logic;
SIGNAL \LessThan2~2_combout\ : std_logic;
SIGNAL \LessThan2~3_combout\ : std_logic;
SIGNAL \stable~10_combout\ : std_logic;
SIGNAL \stable~11_combout\ : std_logic;
SIGNAL \raw[3]~input_o\ : std_logic;
SIGNAL \s0~3_combout\ : std_logic;
SIGNAL \s1~3_combout\ : std_logic;
SIGNAL \cnt[3][0]~193_combout\ : std_logic;
SIGNAL \cnt[3][10]~229_combout\ : std_logic;
SIGNAL \cnt[3][0]~q\ : std_logic;
SIGNAL \cnt[3][0]~194\ : std_logic;
SIGNAL \cnt[3][1]~195_combout\ : std_logic;
SIGNAL \cnt[3][1]~q\ : std_logic;
SIGNAL \cnt[3][1]~196\ : std_logic;
SIGNAL \cnt[3][2]~197_combout\ : std_logic;
SIGNAL \cnt[3][2]~q\ : std_logic;
SIGNAL \cnt[3][2]~198\ : std_logic;
SIGNAL \cnt[3][3]~199_combout\ : std_logic;
SIGNAL \cnt[3][3]~q\ : std_logic;
SIGNAL \cnt[3][3]~200\ : std_logic;
SIGNAL \cnt[3][4]~201_combout\ : std_logic;
SIGNAL \cnt[3][4]~q\ : std_logic;
SIGNAL \cnt[3][4]~202\ : std_logic;
SIGNAL \cnt[3][5]~203_combout\ : std_logic;
SIGNAL \cnt[3][5]~q\ : std_logic;
SIGNAL \cnt[3][5]~204\ : std_logic;
SIGNAL \cnt[3][6]~205_combout\ : std_logic;
SIGNAL \cnt[3][6]~q\ : std_logic;
SIGNAL \cnt[3][6]~206\ : std_logic;
SIGNAL \cnt[3][7]~207_combout\ : std_logic;
SIGNAL \cnt[3][7]~q\ : std_logic;
SIGNAL \cnt[3][7]~208\ : std_logic;
SIGNAL \cnt[3][8]~209_combout\ : std_logic;
SIGNAL \cnt[3][8]~q\ : std_logic;
SIGNAL \cnt[3][8]~210\ : std_logic;
SIGNAL \cnt[3][9]~211_combout\ : std_logic;
SIGNAL \cnt[3][9]~q\ : std_logic;
SIGNAL \cnt[3][9]~212\ : std_logic;
SIGNAL \cnt[3][10]~213_combout\ : std_logic;
SIGNAL \cnt[3][10]~q\ : std_logic;
SIGNAL \cnt[3][10]~214\ : std_logic;
SIGNAL \cnt[3][11]~215_combout\ : std_logic;
SIGNAL \cnt[3][11]~q\ : std_logic;
SIGNAL \cnt[3][11]~216\ : std_logic;
SIGNAL \cnt[3][12]~217_combout\ : std_logic;
SIGNAL \cnt[3][12]~q\ : std_logic;
SIGNAL \cnt[3][12]~218\ : std_logic;
SIGNAL \cnt[3][13]~219_combout\ : std_logic;
SIGNAL \cnt[3][13]~q\ : std_logic;
SIGNAL \cnt[3][13]~220\ : std_logic;
SIGNAL \cnt[3][14]~221_combout\ : std_logic;
SIGNAL \cnt[3][14]~q\ : std_logic;
SIGNAL \cnt[3][14]~222\ : std_logic;
SIGNAL \cnt[3][15]~223_combout\ : std_logic;
SIGNAL \cnt[3][15]~q\ : std_logic;
SIGNAL \cnt[3][15]~224\ : std_logic;
SIGNAL \cnt[3][16]~225_combout\ : std_logic;
SIGNAL \cnt[3][16]~q\ : std_logic;
SIGNAL \cnt[3][16]~226\ : std_logic;
SIGNAL \cnt[3][17]~227_combout\ : std_logic;
SIGNAL \cnt[3][17]~q\ : std_logic;
SIGNAL \cnt[3][17]~228\ : std_logic;
SIGNAL \cnt[3][18]~230_combout\ : std_logic;
SIGNAL \cnt[3][18]~q\ : std_logic;
SIGNAL \LessThan3~0_combout\ : std_logic;
SIGNAL \stable~12_combout\ : std_logic;
SIGNAL \stable~13_combout\ : std_logic;
SIGNAL \LessThan3~1_combout\ : std_logic;
SIGNAL \LessThan3~2_combout\ : std_logic;
SIGNAL \LessThan3~3_combout\ : std_logic;
SIGNAL \stable~14_combout\ : std_logic;
SIGNAL \stable~15_combout\ : std_logic;
SIGNAL \prev~0_combout\ : std_logic;
SIGNAL \key_press~0_combout\ : std_logic;
SIGNAL \key_press[0]~reg0_q\ : std_logic;
SIGNAL \prev~1_combout\ : std_logic;
SIGNAL \key_press~1_combout\ : std_logic;
SIGNAL \key_press[1]~reg0_q\ : std_logic;
SIGNAL \prev~2_combout\ : std_logic;
SIGNAL \key_press~2_combout\ : std_logic;
SIGNAL \key_press[2]~reg0_q\ : std_logic;
SIGNAL \prev~3_combout\ : std_logic;
SIGNAL \key_press~3_combout\ : std_logic;
SIGNAL \key_press[3]~reg0_q\ : std_logic;
SIGNAL stable : std_logic_vector(3 DOWNTO 0);
SIGNAL s1 : std_logic_vector(3 DOWNTO 0);
SIGNAL s0 : std_logic_vector(3 DOWNTO 0);
SIGNAL prev : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_n_rst~input_o\ : std_logic;

BEGIN

ww_clk <= clk;
ww_n_rst <= n_rst;
ww_raw <= raw;
key_in <= ww_key_in;
key_press <= ww_key_press;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\ALT_INV_n_rst~input_o\ <= NOT \n_rst~input_o\;

-- Location: IOOBUF_X34_Y20_N9
\key_in[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => stable(0),
	devoe => ww_devoe,
	o => \key_in[0]~output_o\);

-- Location: IOOBUF_X34_Y7_N9
\key_in[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => stable(1),
	devoe => ww_devoe,
	o => \key_in[1]~output_o\);

-- Location: IOOBUF_X34_Y10_N9
\key_in[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => stable(2),
	devoe => ww_devoe,
	o => \key_in[2]~output_o\);

-- Location: IOOBUF_X34_Y17_N2
\key_in[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => stable(3),
	devoe => ww_devoe,
	o => \key_in[3]~output_o\);

-- Location: IOOBUF_X34_Y18_N16
\key_press[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \key_press[0]~reg0_q\,
	devoe => ww_devoe,
	o => \key_press[0]~output_o\);

-- Location: IOOBUF_X34_Y9_N9
\key_press[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \key_press[1]~reg0_q\,
	devoe => ww_devoe,
	o => \key_press[1]~output_o\);

-- Location: IOOBUF_X34_Y9_N2
\key_press[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \key_press[2]~reg0_q\,
	devoe => ww_devoe,
	o => \key_press[2]~output_o\);

-- Location: IOOBUF_X34_Y17_N23
\key_press[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \key_press[3]~reg0_q\,
	devoe => ww_devoe,
	o => \key_press[3]~output_o\);

-- Location: IOIBUF_X0_Y11_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G2
\clk~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: LCCOMB_X32_Y17_N14
\cnt[0][0]~76\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][0]~76_combout\ = \cnt[0][0]~q\ $ (VCC)
-- \cnt[0][0]~77\ = CARRY(\cnt[0][0]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][0]~q\,
	datad => VCC,
	combout => \cnt[0][0]~76_combout\,
	cout => \cnt[0][0]~77\);

-- Location: IOIBUF_X34_Y17_N15
\n_rst~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_n_rst,
	o => \n_rst~input_o\);

-- Location: IOIBUF_X34_Y19_N15
\raw[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_raw(0),
	o => \raw[0]~input_o\);

-- Location: LCCOMB_X33_Y16_N4
\s0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \s0~0_combout\ = (\n_rst~input_o\ & !\raw[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \n_rst~input_o\,
	datad => \raw[0]~input_o\,
	combout => \s0~0_combout\);

-- Location: FF_X33_Y16_N5
\s0[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s0(0));

-- Location: LCCOMB_X33_Y16_N10
\s1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \s1~0_combout\ = (s0(0) & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => s0(0),
	datad => \n_rst~input_o\,
	combout => \s1~0_combout\);

-- Location: FF_X33_Y16_N11
\s1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s1(0));

-- Location: LCCOMB_X32_Y16_N20
\cnt[0][18]~112\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][18]~112_combout\ = ((\stable~2_combout\) # (stable(0) $ (!s1(0)))) # (!\n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \n_rst~input_o\,
	datab => stable(0),
	datac => \stable~2_combout\,
	datad => s1(0),
	combout => \cnt[0][18]~112_combout\);

-- Location: FF_X32_Y17_N15
\cnt[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][0]~76_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][0]~q\);

-- Location: LCCOMB_X32_Y17_N16
\cnt[0][1]~78\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][1]~78_combout\ = (\cnt[0][1]~q\ & (!\cnt[0][0]~77\)) # (!\cnt[0][1]~q\ & ((\cnt[0][0]~77\) # (GND)))
-- \cnt[0][1]~79\ = CARRY((!\cnt[0][0]~77\) # (!\cnt[0][1]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][1]~q\,
	datad => VCC,
	cin => \cnt[0][0]~77\,
	combout => \cnt[0][1]~78_combout\,
	cout => \cnt[0][1]~79\);

-- Location: FF_X32_Y17_N17
\cnt[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][1]~78_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][1]~q\);

-- Location: LCCOMB_X32_Y17_N18
\cnt[0][2]~80\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][2]~80_combout\ = (\cnt[0][2]~q\ & (\cnt[0][1]~79\ $ (GND))) # (!\cnt[0][2]~q\ & (!\cnt[0][1]~79\ & VCC))
-- \cnt[0][2]~81\ = CARRY((\cnt[0][2]~q\ & !\cnt[0][1]~79\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][2]~q\,
	datad => VCC,
	cin => \cnt[0][1]~79\,
	combout => \cnt[0][2]~80_combout\,
	cout => \cnt[0][2]~81\);

-- Location: FF_X32_Y17_N19
\cnt[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][2]~80_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][2]~q\);

-- Location: LCCOMB_X32_Y17_N20
\cnt[0][3]~82\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][3]~82_combout\ = (\cnt[0][3]~q\ & (!\cnt[0][2]~81\)) # (!\cnt[0][3]~q\ & ((\cnt[0][2]~81\) # (GND)))
-- \cnt[0][3]~83\ = CARRY((!\cnt[0][2]~81\) # (!\cnt[0][3]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][3]~q\,
	datad => VCC,
	cin => \cnt[0][2]~81\,
	combout => \cnt[0][3]~82_combout\,
	cout => \cnt[0][3]~83\);

-- Location: FF_X32_Y17_N21
\cnt[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][3]~82_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][3]~q\);

-- Location: LCCOMB_X32_Y17_N22
\cnt[0][4]~84\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][4]~84_combout\ = (\cnt[0][4]~q\ & (\cnt[0][3]~83\ $ (GND))) # (!\cnt[0][4]~q\ & (!\cnt[0][3]~83\ & VCC))
-- \cnt[0][4]~85\ = CARRY((\cnt[0][4]~q\ & !\cnt[0][3]~83\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][4]~q\,
	datad => VCC,
	cin => \cnt[0][3]~83\,
	combout => \cnt[0][4]~84_combout\,
	cout => \cnt[0][4]~85\);

-- Location: FF_X32_Y17_N23
\cnt[0][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][4]~84_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][4]~q\);

-- Location: LCCOMB_X32_Y17_N24
\cnt[0][5]~86\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][5]~86_combout\ = (\cnt[0][5]~q\ & (!\cnt[0][4]~85\)) # (!\cnt[0][5]~q\ & ((\cnt[0][4]~85\) # (GND)))
-- \cnt[0][5]~87\ = CARRY((!\cnt[0][4]~85\) # (!\cnt[0][5]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][5]~q\,
	datad => VCC,
	cin => \cnt[0][4]~85\,
	combout => \cnt[0][5]~86_combout\,
	cout => \cnt[0][5]~87\);

-- Location: FF_X32_Y17_N25
\cnt[0][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][5]~86_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][5]~q\);

-- Location: LCCOMB_X32_Y17_N26
\cnt[0][6]~88\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][6]~88_combout\ = (\cnt[0][6]~q\ & (\cnt[0][5]~87\ $ (GND))) # (!\cnt[0][6]~q\ & (!\cnt[0][5]~87\ & VCC))
-- \cnt[0][6]~89\ = CARRY((\cnt[0][6]~q\ & !\cnt[0][5]~87\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][6]~q\,
	datad => VCC,
	cin => \cnt[0][5]~87\,
	combout => \cnt[0][6]~88_combout\,
	cout => \cnt[0][6]~89\);

-- Location: FF_X32_Y17_N27
\cnt[0][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][6]~88_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][6]~q\);

-- Location: LCCOMB_X32_Y17_N28
\cnt[0][7]~90\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][7]~90_combout\ = (\cnt[0][7]~q\ & (!\cnt[0][6]~89\)) # (!\cnt[0][7]~q\ & ((\cnt[0][6]~89\) # (GND)))
-- \cnt[0][7]~91\ = CARRY((!\cnt[0][6]~89\) # (!\cnt[0][7]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][7]~q\,
	datad => VCC,
	cin => \cnt[0][6]~89\,
	combout => \cnt[0][7]~90_combout\,
	cout => \cnt[0][7]~91\);

-- Location: FF_X32_Y17_N29
\cnt[0][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][7]~90_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][7]~q\);

-- Location: LCCOMB_X32_Y17_N30
\cnt[0][8]~92\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][8]~92_combout\ = (\cnt[0][8]~q\ & (\cnt[0][7]~91\ $ (GND))) # (!\cnt[0][8]~q\ & (!\cnt[0][7]~91\ & VCC))
-- \cnt[0][8]~93\ = CARRY((\cnt[0][8]~q\ & !\cnt[0][7]~91\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][8]~q\,
	datad => VCC,
	cin => \cnt[0][7]~91\,
	combout => \cnt[0][8]~92_combout\,
	cout => \cnt[0][8]~93\);

-- Location: FF_X32_Y17_N31
\cnt[0][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][8]~92_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][8]~q\);

-- Location: LCCOMB_X32_Y16_N0
\cnt[0][9]~94\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][9]~94_combout\ = (\cnt[0][9]~q\ & (!\cnt[0][8]~93\)) # (!\cnt[0][9]~q\ & ((\cnt[0][8]~93\) # (GND)))
-- \cnt[0][9]~95\ = CARRY((!\cnt[0][8]~93\) # (!\cnt[0][9]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][9]~q\,
	datad => VCC,
	cin => \cnt[0][8]~93\,
	combout => \cnt[0][9]~94_combout\,
	cout => \cnt[0][9]~95\);

-- Location: FF_X32_Y16_N1
\cnt[0][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][9]~94_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][9]~q\);

-- Location: LCCOMB_X32_Y16_N2
\cnt[0][10]~96\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][10]~96_combout\ = (\cnt[0][10]~q\ & (\cnt[0][9]~95\ $ (GND))) # (!\cnt[0][10]~q\ & (!\cnt[0][9]~95\ & VCC))
-- \cnt[0][10]~97\ = CARRY((\cnt[0][10]~q\ & !\cnt[0][9]~95\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][10]~q\,
	datad => VCC,
	cin => \cnt[0][9]~95\,
	combout => \cnt[0][10]~96_combout\,
	cout => \cnt[0][10]~97\);

-- Location: FF_X32_Y16_N3
\cnt[0][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][10]~96_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][10]~q\);

-- Location: LCCOMB_X32_Y16_N4
\cnt[0][11]~98\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][11]~98_combout\ = (\cnt[0][11]~q\ & (!\cnt[0][10]~97\)) # (!\cnt[0][11]~q\ & ((\cnt[0][10]~97\) # (GND)))
-- \cnt[0][11]~99\ = CARRY((!\cnt[0][10]~97\) # (!\cnt[0][11]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][11]~q\,
	datad => VCC,
	cin => \cnt[0][10]~97\,
	combout => \cnt[0][11]~98_combout\,
	cout => \cnt[0][11]~99\);

-- Location: FF_X32_Y16_N5
\cnt[0][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][11]~98_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][11]~q\);

-- Location: LCCOMB_X32_Y16_N6
\cnt[0][12]~100\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][12]~100_combout\ = (\cnt[0][12]~q\ & (\cnt[0][11]~99\ $ (GND))) # (!\cnt[0][12]~q\ & (!\cnt[0][11]~99\ & VCC))
-- \cnt[0][12]~101\ = CARRY((\cnt[0][12]~q\ & !\cnt[0][11]~99\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][12]~q\,
	datad => VCC,
	cin => \cnt[0][11]~99\,
	combout => \cnt[0][12]~100_combout\,
	cout => \cnt[0][12]~101\);

-- Location: FF_X32_Y16_N7
\cnt[0][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][12]~100_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][12]~q\);

-- Location: LCCOMB_X32_Y16_N8
\cnt[0][13]~102\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][13]~102_combout\ = (\cnt[0][13]~q\ & (!\cnt[0][12]~101\)) # (!\cnt[0][13]~q\ & ((\cnt[0][12]~101\) # (GND)))
-- \cnt[0][13]~103\ = CARRY((!\cnt[0][12]~101\) # (!\cnt[0][13]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][13]~q\,
	datad => VCC,
	cin => \cnt[0][12]~101\,
	combout => \cnt[0][13]~102_combout\,
	cout => \cnt[0][13]~103\);

-- Location: FF_X32_Y16_N9
\cnt[0][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][13]~102_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][13]~q\);

-- Location: LCCOMB_X32_Y16_N10
\cnt[0][14]~104\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][14]~104_combout\ = (\cnt[0][14]~q\ & (\cnt[0][13]~103\ $ (GND))) # (!\cnt[0][14]~q\ & (!\cnt[0][13]~103\ & VCC))
-- \cnt[0][14]~105\ = CARRY((\cnt[0][14]~q\ & !\cnt[0][13]~103\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][14]~q\,
	datad => VCC,
	cin => \cnt[0][13]~103\,
	combout => \cnt[0][14]~104_combout\,
	cout => \cnt[0][14]~105\);

-- Location: FF_X32_Y16_N11
\cnt[0][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][14]~104_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][14]~q\);

-- Location: LCCOMB_X32_Y16_N30
\LessThan0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = (!\cnt[0][12]~q\ & (!\cnt[0][10]~q\ & (!\cnt[0][11]~q\ & !\cnt[0][9]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][12]~q\,
	datab => \cnt[0][10]~q\,
	datac => \cnt[0][11]~q\,
	datad => \cnt[0][9]~q\,
	combout => \LessThan0~0_combout\);

-- Location: LCCOMB_X32_Y16_N12
\cnt[0][15]~106\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][15]~106_combout\ = (\cnt[0][15]~q\ & (!\cnt[0][14]~105\)) # (!\cnt[0][15]~q\ & ((\cnt[0][14]~105\) # (GND)))
-- \cnt[0][15]~107\ = CARRY((!\cnt[0][14]~105\) # (!\cnt[0][15]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][15]~q\,
	datad => VCC,
	cin => \cnt[0][14]~105\,
	combout => \cnt[0][15]~106_combout\,
	cout => \cnt[0][15]~107\);

-- Location: FF_X32_Y16_N13
\cnt[0][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][15]~106_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][15]~q\);

-- Location: LCCOMB_X32_Y16_N14
\cnt[0][16]~108\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][16]~108_combout\ = (\cnt[0][16]~q\ & (\cnt[0][15]~107\ $ (GND))) # (!\cnt[0][16]~q\ & (!\cnt[0][15]~107\ & VCC))
-- \cnt[0][16]~109\ = CARRY((\cnt[0][16]~q\ & !\cnt[0][15]~107\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][16]~q\,
	datad => VCC,
	cin => \cnt[0][15]~107\,
	combout => \cnt[0][16]~108_combout\,
	cout => \cnt[0][16]~109\);

-- Location: FF_X32_Y16_N15
\cnt[0][16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][16]~108_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][16]~q\);

-- Location: LCCOMB_X32_Y16_N28
\stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~0_combout\ = (\cnt[0][16]~q\ & (\cnt[0][15]~q\ & ((\cnt[0][13]~q\) # (\cnt[0][14]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][16]~q\,
	datab => \cnt[0][13]~q\,
	datac => \cnt[0][14]~q\,
	datad => \cnt[0][15]~q\,
	combout => \stable~0_combout\);

-- Location: LCCOMB_X32_Y16_N24
\stable~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~1_combout\ = (\stable~0_combout\ & ((\cnt[0][8]~q\) # ((\cnt[0][14]~q\) # (!\LessThan0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][8]~q\,
	datab => \cnt[0][14]~q\,
	datac => \LessThan0~0_combout\,
	datad => \stable~0_combout\,
	combout => \stable~1_combout\);

-- Location: LCCOMB_X32_Y16_N16
\cnt[0][17]~110\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][17]~110_combout\ = (\cnt[0][17]~q\ & (!\cnt[0][16]~109\)) # (!\cnt[0][17]~q\ & ((\cnt[0][16]~109\) # (GND)))
-- \cnt[0][17]~111\ = CARRY((!\cnt[0][16]~109\) # (!\cnt[0][17]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][17]~q\,
	datad => VCC,
	cin => \cnt[0][16]~109\,
	combout => \cnt[0][17]~110_combout\,
	cout => \cnt[0][17]~111\);

-- Location: FF_X32_Y16_N17
\cnt[0][17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][17]~110_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][17]~q\);

-- Location: LCCOMB_X32_Y16_N18
\cnt[0][18]~113\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[0][18]~113_combout\ = \cnt[0][18]~q\ $ (!\cnt[0][17]~111\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[0][18]~q\,
	cin => \cnt[0][17]~111\,
	combout => \cnt[0][18]~113_combout\);

-- Location: FF_X32_Y16_N19
\cnt[0][18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[0][18]~113_combout\,
	sclr => \cnt[0][18]~112_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[0][18]~q\);

-- Location: LCCOMB_X32_Y17_N0
\LessThan0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = (((!\cnt[0][3]~q\) # (!\cnt[0][0]~q\)) # (!\cnt[0][2]~q\)) # (!\cnt[0][1]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][1]~q\,
	datab => \cnt[0][2]~q\,
	datac => \cnt[0][0]~q\,
	datad => \cnt[0][3]~q\,
	combout => \LessThan0~1_combout\);

-- Location: LCCOMB_X32_Y17_N2
\LessThan0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = (!\cnt[0][14]~q\ & (\LessThan0~0_combout\ & ((\LessThan0~1_combout\) # (!\cnt[0][4]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][4]~q\,
	datab => \LessThan0~1_combout\,
	datac => \cnt[0][14]~q\,
	datad => \LessThan0~0_combout\,
	combout => \LessThan0~2_combout\);

-- Location: LCCOMB_X32_Y17_N12
\LessThan0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = (!\cnt[0][7]~q\ & (!\cnt[0][5]~q\ & (!\cnt[0][6]~q\ & \LessThan0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[0][7]~q\,
	datab => \cnt[0][5]~q\,
	datac => \cnt[0][6]~q\,
	datad => \LessThan0~2_combout\,
	combout => \LessThan0~3_combout\);

-- Location: LCCOMB_X32_Y16_N26
\stable~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~2_combout\ = (\stable~1_combout\ & (\cnt[0][17]~q\ & (\cnt[0][18]~q\ & !\LessThan0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stable~1_combout\,
	datab => \cnt[0][17]~q\,
	datac => \cnt[0][18]~q\,
	datad => \LessThan0~3_combout\,
	combout => \stable~2_combout\);

-- Location: LCCOMB_X33_Y16_N24
\stable~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~3_combout\ = (\stable~2_combout\ & ((s1(0)))) # (!\stable~2_combout\ & (stable(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stable~2_combout\,
	datac => stable(0),
	datad => s1(0),
	combout => \stable~3_combout\);

-- Location: FF_X33_Y16_N25
\stable[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stable~3_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => stable(0));

-- Location: LCCOMB_X32_Y13_N14
\cnt[1][0]~115\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][0]~115_combout\ = \cnt[1][0]~q\ $ (VCC)
-- \cnt[1][0]~116\ = CARRY(\cnt[1][0]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][0]~q\,
	datad => VCC,
	combout => \cnt[1][0]~115_combout\,
	cout => \cnt[1][0]~116\);

-- Location: IOIBUF_X34_Y9_N22
\raw[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_raw(1),
	o => \raw[1]~input_o\);

-- Location: LCCOMB_X33_Y12_N26
\s0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \s0~1_combout\ = (!\raw[1]~input_o\ & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \raw[1]~input_o\,
	datad => \n_rst~input_o\,
	combout => \s0~1_combout\);

-- Location: FF_X33_Y12_N27
\s0[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s0(1));

-- Location: LCCOMB_X33_Y12_N2
\s1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \s1~1_combout\ = (s0(1) & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => s0(1),
	datad => \n_rst~input_o\,
	combout => \s1~1_combout\);

-- Location: FF_X33_Y12_N3
\s1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s1~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s1(1));

-- Location: LCCOMB_X32_Y12_N22
\cnt[1][10]~151\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][10]~151_combout\ = ((\stable~6_combout\) # (s1(1) $ (!stable(1)))) # (!\n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s1(1),
	datab => \n_rst~input_o\,
	datac => \stable~6_combout\,
	datad => stable(1),
	combout => \cnt[1][10]~151_combout\);

-- Location: FF_X32_Y13_N15
\cnt[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][0]~115_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][0]~q\);

-- Location: LCCOMB_X32_Y13_N16
\cnt[1][1]~117\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][1]~117_combout\ = (\cnt[1][1]~q\ & (!\cnt[1][0]~116\)) # (!\cnt[1][1]~q\ & ((\cnt[1][0]~116\) # (GND)))
-- \cnt[1][1]~118\ = CARRY((!\cnt[1][0]~116\) # (!\cnt[1][1]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][1]~q\,
	datad => VCC,
	cin => \cnt[1][0]~116\,
	combout => \cnt[1][1]~117_combout\,
	cout => \cnt[1][1]~118\);

-- Location: FF_X32_Y13_N17
\cnt[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][1]~117_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][1]~q\);

-- Location: LCCOMB_X32_Y13_N18
\cnt[1][2]~119\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][2]~119_combout\ = (\cnt[1][2]~q\ & (\cnt[1][1]~118\ $ (GND))) # (!\cnt[1][2]~q\ & (!\cnt[1][1]~118\ & VCC))
-- \cnt[1][2]~120\ = CARRY((\cnt[1][2]~q\ & !\cnt[1][1]~118\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][2]~q\,
	datad => VCC,
	cin => \cnt[1][1]~118\,
	combout => \cnt[1][2]~119_combout\,
	cout => \cnt[1][2]~120\);

-- Location: FF_X32_Y13_N19
\cnt[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][2]~119_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][2]~q\);

-- Location: LCCOMB_X32_Y13_N20
\cnt[1][3]~121\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][3]~121_combout\ = (\cnt[1][3]~q\ & (!\cnt[1][2]~120\)) # (!\cnt[1][3]~q\ & ((\cnt[1][2]~120\) # (GND)))
-- \cnt[1][3]~122\ = CARRY((!\cnt[1][2]~120\) # (!\cnt[1][3]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][3]~q\,
	datad => VCC,
	cin => \cnt[1][2]~120\,
	combout => \cnt[1][3]~121_combout\,
	cout => \cnt[1][3]~122\);

-- Location: FF_X32_Y13_N21
\cnt[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][3]~121_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][3]~q\);

-- Location: LCCOMB_X32_Y13_N22
\cnt[1][4]~123\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][4]~123_combout\ = (\cnt[1][4]~q\ & (\cnt[1][3]~122\ $ (GND))) # (!\cnt[1][4]~q\ & (!\cnt[1][3]~122\ & VCC))
-- \cnt[1][4]~124\ = CARRY((\cnt[1][4]~q\ & !\cnt[1][3]~122\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][4]~q\,
	datad => VCC,
	cin => \cnt[1][3]~122\,
	combout => \cnt[1][4]~123_combout\,
	cout => \cnt[1][4]~124\);

-- Location: FF_X32_Y13_N23
\cnt[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][4]~123_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][4]~q\);

-- Location: LCCOMB_X32_Y13_N24
\cnt[1][5]~125\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][5]~125_combout\ = (\cnt[1][5]~q\ & (!\cnt[1][4]~124\)) # (!\cnt[1][5]~q\ & ((\cnt[1][4]~124\) # (GND)))
-- \cnt[1][5]~126\ = CARRY((!\cnt[1][4]~124\) # (!\cnt[1][5]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][5]~q\,
	datad => VCC,
	cin => \cnt[1][4]~124\,
	combout => \cnt[1][5]~125_combout\,
	cout => \cnt[1][5]~126\);

-- Location: FF_X32_Y13_N25
\cnt[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][5]~125_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][5]~q\);

-- Location: LCCOMB_X32_Y13_N26
\cnt[1][6]~127\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][6]~127_combout\ = (\cnt[1][6]~q\ & (\cnt[1][5]~126\ $ (GND))) # (!\cnt[1][6]~q\ & (!\cnt[1][5]~126\ & VCC))
-- \cnt[1][6]~128\ = CARRY((\cnt[1][6]~q\ & !\cnt[1][5]~126\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][6]~q\,
	datad => VCC,
	cin => \cnt[1][5]~126\,
	combout => \cnt[1][6]~127_combout\,
	cout => \cnt[1][6]~128\);

-- Location: FF_X32_Y13_N27
\cnt[1][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][6]~127_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][6]~q\);

-- Location: LCCOMB_X32_Y13_N28
\cnt[1][7]~129\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][7]~129_combout\ = (\cnt[1][7]~q\ & (!\cnt[1][6]~128\)) # (!\cnt[1][7]~q\ & ((\cnt[1][6]~128\) # (GND)))
-- \cnt[1][7]~130\ = CARRY((!\cnt[1][6]~128\) # (!\cnt[1][7]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][7]~q\,
	datad => VCC,
	cin => \cnt[1][6]~128\,
	combout => \cnt[1][7]~129_combout\,
	cout => \cnt[1][7]~130\);

-- Location: FF_X32_Y13_N29
\cnt[1][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][7]~129_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][7]~q\);

-- Location: LCCOMB_X32_Y13_N30
\cnt[1][8]~131\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][8]~131_combout\ = (\cnt[1][8]~q\ & (\cnt[1][7]~130\ $ (GND))) # (!\cnt[1][8]~q\ & (!\cnt[1][7]~130\ & VCC))
-- \cnt[1][8]~132\ = CARRY((\cnt[1][8]~q\ & !\cnt[1][7]~130\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][8]~q\,
	datad => VCC,
	cin => \cnt[1][7]~130\,
	combout => \cnt[1][8]~131_combout\,
	cout => \cnt[1][8]~132\);

-- Location: FF_X32_Y13_N31
\cnt[1][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][8]~131_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][8]~q\);

-- Location: LCCOMB_X32_Y12_N0
\cnt[1][9]~133\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][9]~133_combout\ = (\cnt[1][9]~q\ & (!\cnt[1][8]~132\)) # (!\cnt[1][9]~q\ & ((\cnt[1][8]~132\) # (GND)))
-- \cnt[1][9]~134\ = CARRY((!\cnt[1][8]~132\) # (!\cnt[1][9]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][9]~q\,
	datad => VCC,
	cin => \cnt[1][8]~132\,
	combout => \cnt[1][9]~133_combout\,
	cout => \cnt[1][9]~134\);

-- Location: FF_X32_Y12_N1
\cnt[1][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][9]~133_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][9]~q\);

-- Location: LCCOMB_X32_Y12_N2
\cnt[1][10]~135\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][10]~135_combout\ = (\cnt[1][10]~q\ & (\cnt[1][9]~134\ $ (GND))) # (!\cnt[1][10]~q\ & (!\cnt[1][9]~134\ & VCC))
-- \cnt[1][10]~136\ = CARRY((\cnt[1][10]~q\ & !\cnt[1][9]~134\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][10]~q\,
	datad => VCC,
	cin => \cnt[1][9]~134\,
	combout => \cnt[1][10]~135_combout\,
	cout => \cnt[1][10]~136\);

-- Location: FF_X32_Y12_N3
\cnt[1][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][10]~135_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][10]~q\);

-- Location: LCCOMB_X32_Y12_N4
\cnt[1][11]~137\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][11]~137_combout\ = (\cnt[1][11]~q\ & (!\cnt[1][10]~136\)) # (!\cnt[1][11]~q\ & ((\cnt[1][10]~136\) # (GND)))
-- \cnt[1][11]~138\ = CARRY((!\cnt[1][10]~136\) # (!\cnt[1][11]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][11]~q\,
	datad => VCC,
	cin => \cnt[1][10]~136\,
	combout => \cnt[1][11]~137_combout\,
	cout => \cnt[1][11]~138\);

-- Location: FF_X32_Y12_N5
\cnt[1][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][11]~137_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][11]~q\);

-- Location: LCCOMB_X32_Y12_N6
\cnt[1][12]~139\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][12]~139_combout\ = (\cnt[1][12]~q\ & (\cnt[1][11]~138\ $ (GND))) # (!\cnt[1][12]~q\ & (!\cnt[1][11]~138\ & VCC))
-- \cnt[1][12]~140\ = CARRY((\cnt[1][12]~q\ & !\cnt[1][11]~138\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][12]~q\,
	datad => VCC,
	cin => \cnt[1][11]~138\,
	combout => \cnt[1][12]~139_combout\,
	cout => \cnt[1][12]~140\);

-- Location: FF_X32_Y12_N7
\cnt[1][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][12]~139_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][12]~q\);

-- Location: LCCOMB_X32_Y12_N8
\cnt[1][13]~141\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][13]~141_combout\ = (\cnt[1][13]~q\ & (!\cnt[1][12]~140\)) # (!\cnt[1][13]~q\ & ((\cnt[1][12]~140\) # (GND)))
-- \cnt[1][13]~142\ = CARRY((!\cnt[1][12]~140\) # (!\cnt[1][13]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][13]~q\,
	datad => VCC,
	cin => \cnt[1][12]~140\,
	combout => \cnt[1][13]~141_combout\,
	cout => \cnt[1][13]~142\);

-- Location: FF_X32_Y12_N9
\cnt[1][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][13]~141_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][13]~q\);

-- Location: LCCOMB_X32_Y12_N10
\cnt[1][14]~143\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][14]~143_combout\ = (\cnt[1][14]~q\ & (\cnt[1][13]~142\ $ (GND))) # (!\cnt[1][14]~q\ & (!\cnt[1][13]~142\ & VCC))
-- \cnt[1][14]~144\ = CARRY((\cnt[1][14]~q\ & !\cnt[1][13]~142\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][14]~q\,
	datad => VCC,
	cin => \cnt[1][13]~142\,
	combout => \cnt[1][14]~143_combout\,
	cout => \cnt[1][14]~144\);

-- Location: FF_X32_Y12_N11
\cnt[1][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][14]~143_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][14]~q\);

-- Location: LCCOMB_X32_Y12_N12
\cnt[1][15]~145\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][15]~145_combout\ = (\cnt[1][15]~q\ & (!\cnt[1][14]~144\)) # (!\cnt[1][15]~q\ & ((\cnt[1][14]~144\) # (GND)))
-- \cnt[1][15]~146\ = CARRY((!\cnt[1][14]~144\) # (!\cnt[1][15]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][15]~q\,
	datad => VCC,
	cin => \cnt[1][14]~144\,
	combout => \cnt[1][15]~145_combout\,
	cout => \cnt[1][15]~146\);

-- Location: FF_X32_Y12_N13
\cnt[1][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][15]~145_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][15]~q\);

-- Location: LCCOMB_X32_Y12_N14
\cnt[1][16]~147\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][16]~147_combout\ = (\cnt[1][16]~q\ & (\cnt[1][15]~146\ $ (GND))) # (!\cnt[1][16]~q\ & (!\cnt[1][15]~146\ & VCC))
-- \cnt[1][16]~148\ = CARRY((\cnt[1][16]~q\ & !\cnt[1][15]~146\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][16]~q\,
	datad => VCC,
	cin => \cnt[1][15]~146\,
	combout => \cnt[1][16]~147_combout\,
	cout => \cnt[1][16]~148\);

-- Location: FF_X32_Y12_N15
\cnt[1][16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][16]~147_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][16]~q\);

-- Location: LCCOMB_X32_Y12_N16
\cnt[1][17]~149\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][17]~149_combout\ = (\cnt[1][17]~q\ & (!\cnt[1][16]~148\)) # (!\cnt[1][17]~q\ & ((\cnt[1][16]~148\) # (GND)))
-- \cnt[1][17]~150\ = CARRY((!\cnt[1][16]~148\) # (!\cnt[1][17]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[1][17]~q\,
	datad => VCC,
	cin => \cnt[1][16]~148\,
	combout => \cnt[1][17]~149_combout\,
	cout => \cnt[1][17]~150\);

-- Location: FF_X32_Y12_N17
\cnt[1][17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][17]~149_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][17]~q\);

-- Location: LCCOMB_X32_Y12_N30
\LessThan1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = (!\cnt[1][12]~q\ & (!\cnt[1][10]~q\ & (!\cnt[1][11]~q\ & !\cnt[1][9]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][12]~q\,
	datab => \cnt[1][10]~q\,
	datac => \cnt[1][11]~q\,
	datad => \cnt[1][9]~q\,
	combout => \LessThan1~0_combout\);

-- Location: LCCOMB_X32_Y12_N28
\stable~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~4_combout\ = (\cnt[1][16]~q\ & (\cnt[1][15]~q\ & ((\cnt[1][13]~q\) # (\cnt[1][14]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][16]~q\,
	datab => \cnt[1][13]~q\,
	datac => \cnt[1][14]~q\,
	datad => \cnt[1][15]~q\,
	combout => \stable~4_combout\);

-- Location: LCCOMB_X32_Y12_N20
\stable~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~5_combout\ = (\stable~4_combout\ & ((\cnt[1][8]~q\) # ((\cnt[1][14]~q\) # (!\LessThan1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][8]~q\,
	datab => \cnt[1][14]~q\,
	datac => \LessThan1~0_combout\,
	datad => \stable~4_combout\,
	combout => \stable~5_combout\);

-- Location: LCCOMB_X32_Y12_N18
\cnt[1][18]~152\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[1][18]~152_combout\ = \cnt[1][18]~q\ $ (!\cnt[1][17]~150\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][18]~q\,
	cin => \cnt[1][17]~150\,
	combout => \cnt[1][18]~152_combout\);

-- Location: FF_X32_Y12_N19
\cnt[1][18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[1][18]~152_combout\,
	sclr => \cnt[1][10]~151_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[1][18]~q\);

-- Location: LCCOMB_X32_Y13_N8
\LessThan1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = (((!\cnt[1][2]~q\) # (!\cnt[1][0]~q\)) # (!\cnt[1][1]~q\)) # (!\cnt[1][3]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][3]~q\,
	datab => \cnt[1][1]~q\,
	datac => \cnt[1][0]~q\,
	datad => \cnt[1][2]~q\,
	combout => \LessThan1~1_combout\);

-- Location: LCCOMB_X32_Y13_N2
\LessThan1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan1~2_combout\ = (!\cnt[1][14]~q\ & (\LessThan1~0_combout\ & ((\LessThan1~1_combout\) # (!\cnt[1][4]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][4]~q\,
	datab => \LessThan1~1_combout\,
	datac => \cnt[1][14]~q\,
	datad => \LessThan1~0_combout\,
	combout => \LessThan1~2_combout\);

-- Location: LCCOMB_X32_Y13_N0
\LessThan1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan1~3_combout\ = (!\cnt[1][6]~q\ & (!\cnt[1][5]~q\ & (!\cnt[1][7]~q\ & \LessThan1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][6]~q\,
	datab => \cnt[1][5]~q\,
	datac => \cnt[1][7]~q\,
	datad => \LessThan1~2_combout\,
	combout => \LessThan1~3_combout\);

-- Location: LCCOMB_X32_Y12_N26
\stable~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~6_combout\ = (\cnt[1][17]~q\ & (\stable~5_combout\ & (\cnt[1][18]~q\ & !\LessThan1~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[1][17]~q\,
	datab => \stable~5_combout\,
	datac => \cnt[1][18]~q\,
	datad => \LessThan1~3_combout\,
	combout => \stable~6_combout\);

-- Location: LCCOMB_X33_Y12_N20
\stable~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~7_combout\ = (\stable~6_combout\ & (s1(1))) # (!\stable~6_combout\ & ((stable(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stable~6_combout\,
	datab => s1(1),
	datac => stable(1),
	combout => \stable~7_combout\);

-- Location: FF_X33_Y12_N21
\stable[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stable~7_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => stable(1));

-- Location: IOIBUF_X34_Y9_N15
\raw[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_raw(2),
	o => \raw[2]~input_o\);

-- Location: LCCOMB_X31_Y12_N0
\s0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \s0~2_combout\ = (!\raw[2]~input_o\ & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \raw[2]~input_o\,
	datad => \n_rst~input_o\,
	combout => \s0~2_combout\);

-- Location: FF_X31_Y12_N1
\s0[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s0(2));

-- Location: LCCOMB_X31_Y12_N30
\s1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \s1~2_combout\ = (s0(2) & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => s0(2),
	datad => \n_rst~input_o\,
	combout => \s1~2_combout\);

-- Location: FF_X31_Y12_N31
\s1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s1~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s1(2));

-- Location: LCCOMB_X30_Y13_N14
\cnt[2][0]~154\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][0]~154_combout\ = \cnt[2][0]~q\ $ (VCC)
-- \cnt[2][0]~155\ = CARRY(\cnt[2][0]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][0]~q\,
	datad => VCC,
	combout => \cnt[2][0]~154_combout\,
	cout => \cnt[2][0]~155\);

-- Location: LCCOMB_X30_Y12_N24
\cnt[2][11]~190\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][11]~190_combout\ = ((\stable~10_combout\) # (stable(2) $ (!s1(2)))) # (!\n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \n_rst~input_o\,
	datab => stable(2),
	datac => \stable~10_combout\,
	datad => s1(2),
	combout => \cnt[2][11]~190_combout\);

-- Location: FF_X30_Y13_N15
\cnt[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][0]~154_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][0]~q\);

-- Location: LCCOMB_X30_Y13_N16
\cnt[2][1]~156\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][1]~156_combout\ = (\cnt[2][1]~q\ & (!\cnt[2][0]~155\)) # (!\cnt[2][1]~q\ & ((\cnt[2][0]~155\) # (GND)))
-- \cnt[2][1]~157\ = CARRY((!\cnt[2][0]~155\) # (!\cnt[2][1]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][1]~q\,
	datad => VCC,
	cin => \cnt[2][0]~155\,
	combout => \cnt[2][1]~156_combout\,
	cout => \cnt[2][1]~157\);

-- Location: FF_X30_Y13_N17
\cnt[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][1]~156_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][1]~q\);

-- Location: LCCOMB_X30_Y13_N18
\cnt[2][2]~158\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][2]~158_combout\ = (\cnt[2][2]~q\ & (\cnt[2][1]~157\ $ (GND))) # (!\cnt[2][2]~q\ & (!\cnt[2][1]~157\ & VCC))
-- \cnt[2][2]~159\ = CARRY((\cnt[2][2]~q\ & !\cnt[2][1]~157\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][2]~q\,
	datad => VCC,
	cin => \cnt[2][1]~157\,
	combout => \cnt[2][2]~158_combout\,
	cout => \cnt[2][2]~159\);

-- Location: FF_X30_Y13_N19
\cnt[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][2]~158_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][2]~q\);

-- Location: LCCOMB_X30_Y13_N20
\cnt[2][3]~160\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][3]~160_combout\ = (\cnt[2][3]~q\ & (!\cnt[2][2]~159\)) # (!\cnt[2][3]~q\ & ((\cnt[2][2]~159\) # (GND)))
-- \cnt[2][3]~161\ = CARRY((!\cnt[2][2]~159\) # (!\cnt[2][3]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][3]~q\,
	datad => VCC,
	cin => \cnt[2][2]~159\,
	combout => \cnt[2][3]~160_combout\,
	cout => \cnt[2][3]~161\);

-- Location: FF_X30_Y13_N21
\cnt[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][3]~160_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][3]~q\);

-- Location: LCCOMB_X30_Y13_N22
\cnt[2][4]~162\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][4]~162_combout\ = (\cnt[2][4]~q\ & (\cnt[2][3]~161\ $ (GND))) # (!\cnt[2][4]~q\ & (!\cnt[2][3]~161\ & VCC))
-- \cnt[2][4]~163\ = CARRY((\cnt[2][4]~q\ & !\cnt[2][3]~161\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][4]~q\,
	datad => VCC,
	cin => \cnt[2][3]~161\,
	combout => \cnt[2][4]~162_combout\,
	cout => \cnt[2][4]~163\);

-- Location: FF_X30_Y13_N23
\cnt[2][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][4]~162_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][4]~q\);

-- Location: LCCOMB_X30_Y13_N24
\cnt[2][5]~164\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][5]~164_combout\ = (\cnt[2][5]~q\ & (!\cnt[2][4]~163\)) # (!\cnt[2][5]~q\ & ((\cnt[2][4]~163\) # (GND)))
-- \cnt[2][5]~165\ = CARRY((!\cnt[2][4]~163\) # (!\cnt[2][5]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][5]~q\,
	datad => VCC,
	cin => \cnt[2][4]~163\,
	combout => \cnt[2][5]~164_combout\,
	cout => \cnt[2][5]~165\);

-- Location: FF_X30_Y13_N25
\cnt[2][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][5]~164_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][5]~q\);

-- Location: LCCOMB_X30_Y13_N26
\cnt[2][6]~166\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][6]~166_combout\ = (\cnt[2][6]~q\ & (\cnt[2][5]~165\ $ (GND))) # (!\cnt[2][6]~q\ & (!\cnt[2][5]~165\ & VCC))
-- \cnt[2][6]~167\ = CARRY((\cnt[2][6]~q\ & !\cnt[2][5]~165\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][6]~q\,
	datad => VCC,
	cin => \cnt[2][5]~165\,
	combout => \cnt[2][6]~166_combout\,
	cout => \cnt[2][6]~167\);

-- Location: FF_X30_Y13_N27
\cnt[2][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][6]~166_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][6]~q\);

-- Location: LCCOMB_X30_Y13_N28
\cnt[2][7]~168\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][7]~168_combout\ = (\cnt[2][7]~q\ & (!\cnt[2][6]~167\)) # (!\cnt[2][7]~q\ & ((\cnt[2][6]~167\) # (GND)))
-- \cnt[2][7]~169\ = CARRY((!\cnt[2][6]~167\) # (!\cnt[2][7]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][7]~q\,
	datad => VCC,
	cin => \cnt[2][6]~167\,
	combout => \cnt[2][7]~168_combout\,
	cout => \cnt[2][7]~169\);

-- Location: FF_X30_Y13_N29
\cnt[2][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][7]~168_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][7]~q\);

-- Location: LCCOMB_X30_Y13_N30
\cnt[2][8]~170\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][8]~170_combout\ = (\cnt[2][8]~q\ & (\cnt[2][7]~169\ $ (GND))) # (!\cnt[2][8]~q\ & (!\cnt[2][7]~169\ & VCC))
-- \cnt[2][8]~171\ = CARRY((\cnt[2][8]~q\ & !\cnt[2][7]~169\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][8]~q\,
	datad => VCC,
	cin => \cnt[2][7]~169\,
	combout => \cnt[2][8]~170_combout\,
	cout => \cnt[2][8]~171\);

-- Location: FF_X30_Y13_N31
\cnt[2][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][8]~170_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][8]~q\);

-- Location: LCCOMB_X30_Y12_N0
\cnt[2][9]~172\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][9]~172_combout\ = (\cnt[2][9]~q\ & (!\cnt[2][8]~171\)) # (!\cnt[2][9]~q\ & ((\cnt[2][8]~171\) # (GND)))
-- \cnt[2][9]~173\ = CARRY((!\cnt[2][8]~171\) # (!\cnt[2][9]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][9]~q\,
	datad => VCC,
	cin => \cnt[2][8]~171\,
	combout => \cnt[2][9]~172_combout\,
	cout => \cnt[2][9]~173\);

-- Location: FF_X30_Y12_N1
\cnt[2][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][9]~172_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][9]~q\);

-- Location: LCCOMB_X30_Y12_N2
\cnt[2][10]~174\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][10]~174_combout\ = (\cnt[2][10]~q\ & (\cnt[2][9]~173\ $ (GND))) # (!\cnt[2][10]~q\ & (!\cnt[2][9]~173\ & VCC))
-- \cnt[2][10]~175\ = CARRY((\cnt[2][10]~q\ & !\cnt[2][9]~173\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][10]~q\,
	datad => VCC,
	cin => \cnt[2][9]~173\,
	combout => \cnt[2][10]~174_combout\,
	cout => \cnt[2][10]~175\);

-- Location: FF_X30_Y12_N3
\cnt[2][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][10]~174_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][10]~q\);

-- Location: LCCOMB_X30_Y12_N4
\cnt[2][11]~176\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][11]~176_combout\ = (\cnt[2][11]~q\ & (!\cnt[2][10]~175\)) # (!\cnt[2][11]~q\ & ((\cnt[2][10]~175\) # (GND)))
-- \cnt[2][11]~177\ = CARRY((!\cnt[2][10]~175\) # (!\cnt[2][11]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][11]~q\,
	datad => VCC,
	cin => \cnt[2][10]~175\,
	combout => \cnt[2][11]~176_combout\,
	cout => \cnt[2][11]~177\);

-- Location: FF_X30_Y12_N5
\cnt[2][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][11]~176_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][11]~q\);

-- Location: LCCOMB_X30_Y12_N6
\cnt[2][12]~178\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][12]~178_combout\ = (\cnt[2][12]~q\ & (\cnt[2][11]~177\ $ (GND))) # (!\cnt[2][12]~q\ & (!\cnt[2][11]~177\ & VCC))
-- \cnt[2][12]~179\ = CARRY((\cnt[2][12]~q\ & !\cnt[2][11]~177\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][12]~q\,
	datad => VCC,
	cin => \cnt[2][11]~177\,
	combout => \cnt[2][12]~178_combout\,
	cout => \cnt[2][12]~179\);

-- Location: FF_X30_Y12_N7
\cnt[2][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][12]~178_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][12]~q\);

-- Location: LCCOMB_X30_Y12_N8
\cnt[2][13]~180\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][13]~180_combout\ = (\cnt[2][13]~q\ & (!\cnt[2][12]~179\)) # (!\cnt[2][13]~q\ & ((\cnt[2][12]~179\) # (GND)))
-- \cnt[2][13]~181\ = CARRY((!\cnt[2][12]~179\) # (!\cnt[2][13]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][13]~q\,
	datad => VCC,
	cin => \cnt[2][12]~179\,
	combout => \cnt[2][13]~180_combout\,
	cout => \cnt[2][13]~181\);

-- Location: FF_X30_Y12_N9
\cnt[2][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][13]~180_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][13]~q\);

-- Location: LCCOMB_X30_Y12_N10
\cnt[2][14]~182\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][14]~182_combout\ = (\cnt[2][14]~q\ & (\cnt[2][13]~181\ $ (GND))) # (!\cnt[2][14]~q\ & (!\cnt[2][13]~181\ & VCC))
-- \cnt[2][14]~183\ = CARRY((\cnt[2][14]~q\ & !\cnt[2][13]~181\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][14]~q\,
	datad => VCC,
	cin => \cnt[2][13]~181\,
	combout => \cnt[2][14]~182_combout\,
	cout => \cnt[2][14]~183\);

-- Location: FF_X30_Y12_N11
\cnt[2][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][14]~182_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][14]~q\);

-- Location: LCCOMB_X30_Y12_N12
\cnt[2][15]~184\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][15]~184_combout\ = (\cnt[2][15]~q\ & (!\cnt[2][14]~183\)) # (!\cnt[2][15]~q\ & ((\cnt[2][14]~183\) # (GND)))
-- \cnt[2][15]~185\ = CARRY((!\cnt[2][14]~183\) # (!\cnt[2][15]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][15]~q\,
	datad => VCC,
	cin => \cnt[2][14]~183\,
	combout => \cnt[2][15]~184_combout\,
	cout => \cnt[2][15]~185\);

-- Location: FF_X30_Y12_N13
\cnt[2][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][15]~184_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][15]~q\);

-- Location: LCCOMB_X30_Y12_N14
\cnt[2][16]~186\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][16]~186_combout\ = (\cnt[2][16]~q\ & (\cnt[2][15]~185\ $ (GND))) # (!\cnt[2][16]~q\ & (!\cnt[2][15]~185\ & VCC))
-- \cnt[2][16]~187\ = CARRY((\cnt[2][16]~q\ & !\cnt[2][15]~185\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][16]~q\,
	datad => VCC,
	cin => \cnt[2][15]~185\,
	combout => \cnt[2][16]~186_combout\,
	cout => \cnt[2][16]~187\);

-- Location: FF_X30_Y12_N15
\cnt[2][16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][16]~186_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][16]~q\);

-- Location: LCCOMB_X30_Y12_N16
\cnt[2][17]~188\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][17]~188_combout\ = (\cnt[2][17]~q\ & (!\cnt[2][16]~187\)) # (!\cnt[2][17]~q\ & ((\cnt[2][16]~187\) # (GND)))
-- \cnt[2][17]~189\ = CARRY((!\cnt[2][16]~187\) # (!\cnt[2][17]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[2][17]~q\,
	datad => VCC,
	cin => \cnt[2][16]~187\,
	combout => \cnt[2][17]~188_combout\,
	cout => \cnt[2][17]~189\);

-- Location: FF_X30_Y12_N17
\cnt[2][17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][17]~188_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][17]~q\);

-- Location: LCCOMB_X30_Y12_N18
\cnt[2][18]~191\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[2][18]~191_combout\ = \cnt[2][18]~q\ $ (!\cnt[2][17]~189\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][18]~q\,
	cin => \cnt[2][17]~189\,
	combout => \cnt[2][18]~191_combout\);

-- Location: FF_X30_Y12_N19
\cnt[2][18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[2][18]~191_combout\,
	sclr => \cnt[2][11]~190_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[2][18]~q\);

-- Location: LCCOMB_X30_Y12_N26
\LessThan2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan2~0_combout\ = (!\cnt[2][12]~q\ & (!\cnt[2][9]~q\ & (!\cnt[2][11]~q\ & !\cnt[2][10]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][12]~q\,
	datab => \cnt[2][9]~q\,
	datac => \cnt[2][11]~q\,
	datad => \cnt[2][10]~q\,
	combout => \LessThan2~0_combout\);

-- Location: LCCOMB_X30_Y12_N20
\stable~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~8_combout\ = (\cnt[2][16]~q\ & (\cnt[2][15]~q\ & ((\cnt[2][14]~q\) # (\cnt[2][13]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][14]~q\,
	datab => \cnt[2][16]~q\,
	datac => \cnt[2][13]~q\,
	datad => \cnt[2][15]~q\,
	combout => \stable~8_combout\);

-- Location: LCCOMB_X30_Y12_N28
\stable~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~9_combout\ = (\stable~8_combout\ & ((\cnt[2][14]~q\) # ((\cnt[2][8]~q\) # (!\LessThan2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][14]~q\,
	datab => \LessThan2~0_combout\,
	datac => \cnt[2][8]~q\,
	datad => \stable~8_combout\,
	combout => \stable~9_combout\);

-- Location: LCCOMB_X30_Y13_N8
\LessThan2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan2~1_combout\ = (((!\cnt[2][1]~q\) # (!\cnt[2][0]~q\)) # (!\cnt[2][2]~q\)) # (!\cnt[2][3]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][3]~q\,
	datab => \cnt[2][2]~q\,
	datac => \cnt[2][0]~q\,
	datad => \cnt[2][1]~q\,
	combout => \LessThan2~1_combout\);

-- Location: LCCOMB_X30_Y13_N2
\LessThan2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan2~2_combout\ = (!\cnt[2][14]~q\ & (\LessThan2~0_combout\ & ((\LessThan2~1_combout\) # (!\cnt[2][4]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][4]~q\,
	datab => \cnt[2][14]~q\,
	datac => \LessThan2~1_combout\,
	datad => \LessThan2~0_combout\,
	combout => \LessThan2~2_combout\);

-- Location: LCCOMB_X30_Y13_N12
\LessThan2~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan2~3_combout\ = (!\cnt[2][6]~q\ & (!\cnt[2][7]~q\ & (!\cnt[2][5]~q\ & \LessThan2~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][6]~q\,
	datab => \cnt[2][7]~q\,
	datac => \cnt[2][5]~q\,
	datad => \LessThan2~2_combout\,
	combout => \LessThan2~3_combout\);

-- Location: LCCOMB_X30_Y12_N30
\stable~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~10_combout\ = (\cnt[2][18]~q\ & (\cnt[2][17]~q\ & (\stable~9_combout\ & !\LessThan2~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[2][18]~q\,
	datab => \cnt[2][17]~q\,
	datac => \stable~9_combout\,
	datad => \LessThan2~3_combout\,
	combout => \stable~10_combout\);

-- Location: LCCOMB_X31_Y12_N8
\stable~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~11_combout\ = (\stable~10_combout\ & (s1(2))) # (!\stable~10_combout\ & ((stable(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s1(2),
	datac => stable(2),
	datad => \stable~10_combout\,
	combout => \stable~11_combout\);

-- Location: FF_X31_Y12_N9
\stable[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stable~11_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => stable(2));

-- Location: IOIBUF_X34_Y18_N1
\raw[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_raw(3),
	o => \raw[3]~input_o\);

-- Location: LCCOMB_X31_Y16_N0
\s0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \s0~3_combout\ = (\n_rst~input_o\ & !\raw[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \n_rst~input_o\,
	datad => \raw[3]~input_o\,
	combout => \s0~3_combout\);

-- Location: FF_X31_Y16_N1
\s0[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s0(3));

-- Location: LCCOMB_X31_Y16_N6
\s1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \s1~3_combout\ = (\n_rst~input_o\ & s0(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \n_rst~input_o\,
	datad => s0(3),
	combout => \s1~3_combout\);

-- Location: FF_X31_Y16_N7
\s1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \s1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s1(3));

-- Location: LCCOMB_X30_Y17_N14
\cnt[3][0]~193\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][0]~193_combout\ = \cnt[3][0]~q\ $ (VCC)
-- \cnt[3][0]~194\ = CARRY(\cnt[3][0]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][0]~q\,
	datad => VCC,
	combout => \cnt[3][0]~193_combout\,
	cout => \cnt[3][0]~194\);

-- Location: LCCOMB_X30_Y16_N24
\cnt[3][10]~229\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][10]~229_combout\ = (\stable~14_combout\) # ((s1(3) $ (!stable(3))) # (!\n_rst~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s1(3),
	datab => stable(3),
	datac => \stable~14_combout\,
	datad => \n_rst~input_o\,
	combout => \cnt[3][10]~229_combout\);

-- Location: FF_X30_Y17_N15
\cnt[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][0]~193_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][0]~q\);

-- Location: LCCOMB_X30_Y17_N16
\cnt[3][1]~195\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][1]~195_combout\ = (\cnt[3][1]~q\ & (!\cnt[3][0]~194\)) # (!\cnt[3][1]~q\ & ((\cnt[3][0]~194\) # (GND)))
-- \cnt[3][1]~196\ = CARRY((!\cnt[3][0]~194\) # (!\cnt[3][1]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][1]~q\,
	datad => VCC,
	cin => \cnt[3][0]~194\,
	combout => \cnt[3][1]~195_combout\,
	cout => \cnt[3][1]~196\);

-- Location: FF_X30_Y17_N17
\cnt[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][1]~195_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][1]~q\);

-- Location: LCCOMB_X30_Y17_N18
\cnt[3][2]~197\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][2]~197_combout\ = (\cnt[3][2]~q\ & (\cnt[3][1]~196\ $ (GND))) # (!\cnt[3][2]~q\ & (!\cnt[3][1]~196\ & VCC))
-- \cnt[3][2]~198\ = CARRY((\cnt[3][2]~q\ & !\cnt[3][1]~196\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][2]~q\,
	datad => VCC,
	cin => \cnt[3][1]~196\,
	combout => \cnt[3][2]~197_combout\,
	cout => \cnt[3][2]~198\);

-- Location: FF_X30_Y17_N19
\cnt[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][2]~197_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][2]~q\);

-- Location: LCCOMB_X30_Y17_N20
\cnt[3][3]~199\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][3]~199_combout\ = (\cnt[3][3]~q\ & (!\cnt[3][2]~198\)) # (!\cnt[3][3]~q\ & ((\cnt[3][2]~198\) # (GND)))
-- \cnt[3][3]~200\ = CARRY((!\cnt[3][2]~198\) # (!\cnt[3][3]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][3]~q\,
	datad => VCC,
	cin => \cnt[3][2]~198\,
	combout => \cnt[3][3]~199_combout\,
	cout => \cnt[3][3]~200\);

-- Location: FF_X30_Y17_N21
\cnt[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][3]~199_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][3]~q\);

-- Location: LCCOMB_X30_Y17_N22
\cnt[3][4]~201\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][4]~201_combout\ = (\cnt[3][4]~q\ & (\cnt[3][3]~200\ $ (GND))) # (!\cnt[3][4]~q\ & (!\cnt[3][3]~200\ & VCC))
-- \cnt[3][4]~202\ = CARRY((\cnt[3][4]~q\ & !\cnt[3][3]~200\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][4]~q\,
	datad => VCC,
	cin => \cnt[3][3]~200\,
	combout => \cnt[3][4]~201_combout\,
	cout => \cnt[3][4]~202\);

-- Location: FF_X30_Y17_N23
\cnt[3][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][4]~201_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][4]~q\);

-- Location: LCCOMB_X30_Y17_N24
\cnt[3][5]~203\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][5]~203_combout\ = (\cnt[3][5]~q\ & (!\cnt[3][4]~202\)) # (!\cnt[3][5]~q\ & ((\cnt[3][4]~202\) # (GND)))
-- \cnt[3][5]~204\ = CARRY((!\cnt[3][4]~202\) # (!\cnt[3][5]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][5]~q\,
	datad => VCC,
	cin => \cnt[3][4]~202\,
	combout => \cnt[3][5]~203_combout\,
	cout => \cnt[3][5]~204\);

-- Location: FF_X30_Y17_N25
\cnt[3][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][5]~203_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][5]~q\);

-- Location: LCCOMB_X30_Y17_N26
\cnt[3][6]~205\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][6]~205_combout\ = (\cnt[3][6]~q\ & (\cnt[3][5]~204\ $ (GND))) # (!\cnt[3][6]~q\ & (!\cnt[3][5]~204\ & VCC))
-- \cnt[3][6]~206\ = CARRY((\cnt[3][6]~q\ & !\cnt[3][5]~204\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][6]~q\,
	datad => VCC,
	cin => \cnt[3][5]~204\,
	combout => \cnt[3][6]~205_combout\,
	cout => \cnt[3][6]~206\);

-- Location: FF_X30_Y17_N27
\cnt[3][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][6]~205_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][6]~q\);

-- Location: LCCOMB_X30_Y17_N28
\cnt[3][7]~207\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][7]~207_combout\ = (\cnt[3][7]~q\ & (!\cnt[3][6]~206\)) # (!\cnt[3][7]~q\ & ((\cnt[3][6]~206\) # (GND)))
-- \cnt[3][7]~208\ = CARRY((!\cnt[3][6]~206\) # (!\cnt[3][7]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][7]~q\,
	datad => VCC,
	cin => \cnt[3][6]~206\,
	combout => \cnt[3][7]~207_combout\,
	cout => \cnt[3][7]~208\);

-- Location: FF_X30_Y17_N29
\cnt[3][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][7]~207_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][7]~q\);

-- Location: LCCOMB_X30_Y17_N30
\cnt[3][8]~209\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][8]~209_combout\ = (\cnt[3][8]~q\ & (\cnt[3][7]~208\ $ (GND))) # (!\cnt[3][8]~q\ & (!\cnt[3][7]~208\ & VCC))
-- \cnt[3][8]~210\ = CARRY((\cnt[3][8]~q\ & !\cnt[3][7]~208\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][8]~q\,
	datad => VCC,
	cin => \cnt[3][7]~208\,
	combout => \cnt[3][8]~209_combout\,
	cout => \cnt[3][8]~210\);

-- Location: FF_X30_Y17_N31
\cnt[3][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][8]~209_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][8]~q\);

-- Location: LCCOMB_X30_Y16_N0
\cnt[3][9]~211\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][9]~211_combout\ = (\cnt[3][9]~q\ & (!\cnt[3][8]~210\)) # (!\cnt[3][9]~q\ & ((\cnt[3][8]~210\) # (GND)))
-- \cnt[3][9]~212\ = CARRY((!\cnt[3][8]~210\) # (!\cnt[3][9]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][9]~q\,
	datad => VCC,
	cin => \cnt[3][8]~210\,
	combout => \cnt[3][9]~211_combout\,
	cout => \cnt[3][9]~212\);

-- Location: FF_X30_Y16_N1
\cnt[3][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][9]~211_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][9]~q\);

-- Location: LCCOMB_X30_Y16_N2
\cnt[3][10]~213\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][10]~213_combout\ = (\cnt[3][10]~q\ & (\cnt[3][9]~212\ $ (GND))) # (!\cnt[3][10]~q\ & (!\cnt[3][9]~212\ & VCC))
-- \cnt[3][10]~214\ = CARRY((\cnt[3][10]~q\ & !\cnt[3][9]~212\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][10]~q\,
	datad => VCC,
	cin => \cnt[3][9]~212\,
	combout => \cnt[3][10]~213_combout\,
	cout => \cnt[3][10]~214\);

-- Location: FF_X30_Y16_N3
\cnt[3][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][10]~213_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][10]~q\);

-- Location: LCCOMB_X30_Y16_N4
\cnt[3][11]~215\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][11]~215_combout\ = (\cnt[3][11]~q\ & (!\cnt[3][10]~214\)) # (!\cnt[3][11]~q\ & ((\cnt[3][10]~214\) # (GND)))
-- \cnt[3][11]~216\ = CARRY((!\cnt[3][10]~214\) # (!\cnt[3][11]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][11]~q\,
	datad => VCC,
	cin => \cnt[3][10]~214\,
	combout => \cnt[3][11]~215_combout\,
	cout => \cnt[3][11]~216\);

-- Location: FF_X30_Y16_N5
\cnt[3][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][11]~215_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][11]~q\);

-- Location: LCCOMB_X30_Y16_N6
\cnt[3][12]~217\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][12]~217_combout\ = (\cnt[3][12]~q\ & (\cnt[3][11]~216\ $ (GND))) # (!\cnt[3][12]~q\ & (!\cnt[3][11]~216\ & VCC))
-- \cnt[3][12]~218\ = CARRY((\cnt[3][12]~q\ & !\cnt[3][11]~216\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][12]~q\,
	datad => VCC,
	cin => \cnt[3][11]~216\,
	combout => \cnt[3][12]~217_combout\,
	cout => \cnt[3][12]~218\);

-- Location: FF_X30_Y16_N7
\cnt[3][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][12]~217_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][12]~q\);

-- Location: LCCOMB_X30_Y16_N8
\cnt[3][13]~219\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][13]~219_combout\ = (\cnt[3][13]~q\ & (!\cnt[3][12]~218\)) # (!\cnt[3][13]~q\ & ((\cnt[3][12]~218\) # (GND)))
-- \cnt[3][13]~220\ = CARRY((!\cnt[3][12]~218\) # (!\cnt[3][13]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][13]~q\,
	datad => VCC,
	cin => \cnt[3][12]~218\,
	combout => \cnt[3][13]~219_combout\,
	cout => \cnt[3][13]~220\);

-- Location: FF_X30_Y16_N9
\cnt[3][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][13]~219_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][13]~q\);

-- Location: LCCOMB_X30_Y16_N10
\cnt[3][14]~221\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][14]~221_combout\ = (\cnt[3][14]~q\ & (\cnt[3][13]~220\ $ (GND))) # (!\cnt[3][14]~q\ & (!\cnt[3][13]~220\ & VCC))
-- \cnt[3][14]~222\ = CARRY((\cnt[3][14]~q\ & !\cnt[3][13]~220\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][14]~q\,
	datad => VCC,
	cin => \cnt[3][13]~220\,
	combout => \cnt[3][14]~221_combout\,
	cout => \cnt[3][14]~222\);

-- Location: FF_X30_Y16_N11
\cnt[3][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][14]~221_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][14]~q\);

-- Location: LCCOMB_X30_Y16_N12
\cnt[3][15]~223\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][15]~223_combout\ = (\cnt[3][15]~q\ & (!\cnt[3][14]~222\)) # (!\cnt[3][15]~q\ & ((\cnt[3][14]~222\) # (GND)))
-- \cnt[3][15]~224\ = CARRY((!\cnt[3][14]~222\) # (!\cnt[3][15]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][15]~q\,
	datad => VCC,
	cin => \cnt[3][14]~222\,
	combout => \cnt[3][15]~223_combout\,
	cout => \cnt[3][15]~224\);

-- Location: FF_X30_Y16_N13
\cnt[3][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][15]~223_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][15]~q\);

-- Location: LCCOMB_X30_Y16_N14
\cnt[3][16]~225\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][16]~225_combout\ = (\cnt[3][16]~q\ & (\cnt[3][15]~224\ $ (GND))) # (!\cnt[3][16]~q\ & (!\cnt[3][15]~224\ & VCC))
-- \cnt[3][16]~226\ = CARRY((\cnt[3][16]~q\ & !\cnt[3][15]~224\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][16]~q\,
	datad => VCC,
	cin => \cnt[3][15]~224\,
	combout => \cnt[3][16]~225_combout\,
	cout => \cnt[3][16]~226\);

-- Location: FF_X30_Y16_N15
\cnt[3][16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][16]~225_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][16]~q\);

-- Location: LCCOMB_X30_Y16_N16
\cnt[3][17]~227\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][17]~227_combout\ = (\cnt[3][17]~q\ & (!\cnt[3][16]~226\)) # (!\cnt[3][17]~q\ & ((\cnt[3][16]~226\) # (GND)))
-- \cnt[3][17]~228\ = CARRY((!\cnt[3][16]~226\) # (!\cnt[3][17]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \cnt[3][17]~q\,
	datad => VCC,
	cin => \cnt[3][16]~226\,
	combout => \cnt[3][17]~227_combout\,
	cout => \cnt[3][17]~228\);

-- Location: FF_X30_Y16_N17
\cnt[3][17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][17]~227_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][17]~q\);

-- Location: LCCOMB_X30_Y16_N18
\cnt[3][18]~230\ : cycloneive_lcell_comb
-- Equation(s):
-- \cnt[3][18]~230_combout\ = \cnt[3][18]~q\ $ (!\cnt[3][17]~228\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][18]~q\,
	cin => \cnt[3][17]~228\,
	combout => \cnt[3][18]~230_combout\);

-- Location: FF_X30_Y16_N19
\cnt[3][18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cnt[3][18]~230_combout\,
	sclr => \cnt[3][10]~229_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cnt[3][18]~q\);

-- Location: LCCOMB_X30_Y16_N26
\LessThan3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan3~0_combout\ = (!\cnt[3][12]~q\ & (!\cnt[3][9]~q\ & (!\cnt[3][11]~q\ & !\cnt[3][10]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][12]~q\,
	datab => \cnt[3][9]~q\,
	datac => \cnt[3][11]~q\,
	datad => \cnt[3][10]~q\,
	combout => \LessThan3~0_combout\);

-- Location: LCCOMB_X30_Y16_N20
\stable~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~12_combout\ = (\cnt[3][16]~q\ & (\cnt[3][15]~q\ & ((\cnt[3][14]~q\) # (\cnt[3][13]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][14]~q\,
	datab => \cnt[3][16]~q\,
	datac => \cnt[3][13]~q\,
	datad => \cnt[3][15]~q\,
	combout => \stable~12_combout\);

-- Location: LCCOMB_X30_Y16_N28
\stable~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~13_combout\ = (\stable~12_combout\ & ((\cnt[3][14]~q\) # ((\cnt[3][8]~q\) # (!\LessThan3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][14]~q\,
	datab => \LessThan3~0_combout\,
	datac => \cnt[3][8]~q\,
	datad => \stable~12_combout\,
	combout => \stable~13_combout\);

-- Location: LCCOMB_X30_Y17_N4
\LessThan3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan3~1_combout\ = (((!\cnt[3][1]~q\) # (!\cnt[3][0]~q\)) # (!\cnt[3][2]~q\)) # (!\cnt[3][3]~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][3]~q\,
	datab => \cnt[3][2]~q\,
	datac => \cnt[3][0]~q\,
	datad => \cnt[3][1]~q\,
	combout => \LessThan3~1_combout\);

-- Location: LCCOMB_X30_Y17_N2
\LessThan3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan3~2_combout\ = (!\cnt[3][14]~q\ & (\LessThan3~0_combout\ & ((\LessThan3~1_combout\) # (!\cnt[3][4]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][4]~q\,
	datab => \cnt[3][14]~q\,
	datac => \LessThan3~1_combout\,
	datad => \LessThan3~0_combout\,
	combout => \LessThan3~2_combout\);

-- Location: LCCOMB_X30_Y17_N12
\LessThan3~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan3~3_combout\ = (!\cnt[3][6]~q\ & (!\cnt[3][5]~q\ & (!\cnt[3][7]~q\ & \LessThan3~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][6]~q\,
	datab => \cnt[3][5]~q\,
	datac => \cnt[3][7]~q\,
	datad => \LessThan3~2_combout\,
	combout => \LessThan3~3_combout\);

-- Location: LCCOMB_X30_Y16_N30
\stable~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~14_combout\ = (\cnt[3][18]~q\ & (\cnt[3][17]~q\ & (\stable~13_combout\ & !\LessThan3~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cnt[3][18]~q\,
	datab => \cnt[3][17]~q\,
	datac => \stable~13_combout\,
	datad => \LessThan3~3_combout\,
	combout => \stable~14_combout\);

-- Location: LCCOMB_X31_Y16_N8
\stable~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \stable~15_combout\ = (\stable~14_combout\ & (s1(3))) # (!\stable~14_combout\ & ((stable(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s1(3),
	datac => stable(3),
	datad => \stable~14_combout\,
	combout => \stable~15_combout\);

-- Location: FF_X31_Y16_N9
\stable[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stable~15_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => stable(3));

-- Location: LCCOMB_X33_Y16_N12
\prev~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \prev~0_combout\ = (stable(0) & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => stable(0),
	datad => \n_rst~input_o\,
	combout => \prev~0_combout\);

-- Location: FF_X33_Y16_N13
\prev[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \prev~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev(0));

-- Location: LCCOMB_X33_Y16_N22
\key_press~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \key_press~0_combout\ = (!prev(0) & stable(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => prev(0),
	datad => stable(0),
	combout => \key_press~0_combout\);

-- Location: FF_X33_Y16_N23
\key_press[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_press~0_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_press[0]~reg0_q\);

-- Location: LCCOMB_X33_Y12_N0
\prev~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \prev~1_combout\ = (stable(1) & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => stable(1),
	datad => \n_rst~input_o\,
	combout => \prev~1_combout\);

-- Location: FF_X33_Y12_N1
\prev[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \prev~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev(1));

-- Location: LCCOMB_X33_Y12_N14
\key_press~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \key_press~1_combout\ = (!prev(1) & stable(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => prev(1),
	datad => stable(1),
	combout => \key_press~1_combout\);

-- Location: FF_X33_Y12_N15
\key_press[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_press~1_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_press[1]~reg0_q\);

-- Location: LCCOMB_X32_Y12_N24
\prev~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \prev~2_combout\ = (stable(2) & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => stable(2),
	datad => \n_rst~input_o\,
	combout => \prev~2_combout\);

-- Location: FF_X32_Y12_N25
\prev[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \prev~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev(2));

-- Location: LCCOMB_X33_Y12_N8
\key_press~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \key_press~2_combout\ = (stable(2) & !prev(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => stable(2),
	datad => prev(2),
	combout => \key_press~2_combout\);

-- Location: FF_X33_Y12_N9
\key_press[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_press~2_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_press[2]~reg0_q\);

-- Location: LCCOMB_X33_Y16_N2
\prev~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \prev~3_combout\ = (stable(3) & \n_rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => stable(3),
	datad => \n_rst~input_o\,
	combout => \prev~3_combout\);

-- Location: FF_X33_Y16_N3
\prev[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \prev~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev(3));

-- Location: LCCOMB_X33_Y16_N0
\key_press~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \key_press~3_combout\ = (stable(3) & !prev(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => stable(3),
	datad => prev(3),
	combout => \key_press~3_combout\);

-- Location: FF_X33_Y16_N1
\key_press[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \key_press~3_combout\,
	sclr => \ALT_INV_n_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \key_press[3]~reg0_q\);

ww_key_in(0) <= \key_in[0]~output_o\;

ww_key_in(1) <= \key_in[1]~output_o\;

ww_key_in(2) <= \key_in[2]~output_o\;

ww_key_in(3) <= \key_in[3]~output_o\;

ww_key_press(0) <= \key_press[0]~output_o\;

ww_key_press(1) <= \key_press[1]~output_o\;

ww_key_press(2) <= \key_press[2]~output_o\;

ww_key_press(3) <= \key_press[3]~output_o\;
END structure;


