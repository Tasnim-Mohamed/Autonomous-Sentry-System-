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

-- DATE "12/07/2026 22:58:12"

-- 
-- Device: Altera EP4CE6E22C8 Package TQFP144
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	msg_rom IS
    PORT (
	msg : IN std_logic_vector(3 DOWNTO 0);
	idx : IN std_logic_vector(4 DOWNTO 0);
	ch : BUFFER std_logic_vector(7 DOWNTO 0)
	);
END msg_rom;

-- Design Ports Information
-- ch[0]	=>  Location: PIN_98,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ch[1]	=>  Location: PIN_84,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ch[2]	=>  Location: PIN_100,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ch[3]	=>  Location: PIN_126,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ch[4]	=>  Location: PIN_121,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ch[5]	=>  Location: PIN_59,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ch[6]	=>  Location: PIN_125,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ch[7]	=>  Location: PIN_105,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- msg[3]	=>  Location: PIN_120,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- msg[2]	=>  Location: PIN_87,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- msg[1]	=>  Location: PIN_49,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- idx[4]	=>  Location: PIN_7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- msg[0]	=>  Location: PIN_60,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- idx[3]	=>  Location: PIN_132,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- idx[2]	=>  Location: PIN_104,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- idx[1]	=>  Location: PIN_64,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- idx[0]	=>  Location: PIN_127,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF msg_rom IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_msg : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_idx : std_logic_vector(4 DOWNTO 0);
SIGNAL ww_ch : std_logic_vector(7 DOWNTO 0);
SIGNAL \ch[0]~output_o\ : std_logic;
SIGNAL \ch[1]~output_o\ : std_logic;
SIGNAL \ch[2]~output_o\ : std_logic;
SIGNAL \ch[3]~output_o\ : std_logic;
SIGNAL \ch[4]~output_o\ : std_logic;
SIGNAL \ch[5]~output_o\ : std_logic;
SIGNAL \ch[6]~output_o\ : std_logic;
SIGNAL \ch[7]~output_o\ : std_logic;
SIGNAL \msg[1]~input_o\ : std_logic;
SIGNAL \idx[0]~input_o\ : std_logic;
SIGNAL \idx[3]~input_o\ : std_logic;
SIGNAL \idx[1]~input_o\ : std_logic;
SIGNAL \idx[2]~input_o\ : std_logic;
SIGNAL \Mux89~0_combout\ : std_logic;
SIGNAL \msg[0]~input_o\ : std_logic;
SIGNAL \Mux64~0_combout\ : std_logic;
SIGNAL \msg[2]~input_o\ : std_logic;
SIGNAL \Mux69~0_combout\ : std_logic;
SIGNAL \Mux107~1_combout\ : std_logic;
SIGNAL \Mux82~0_combout\ : std_logic;
SIGNAL \Mux107~2_combout\ : std_logic;
SIGNAL \idx[4]~input_o\ : std_logic;
SIGNAL \Mux97~0_combout\ : std_logic;
SIGNAL \Mux75~0_combout\ : std_logic;
SIGNAL \c~3_combout\ : std_logic;
SIGNAL \c~4_combout\ : std_logic;
SIGNAL \Mux58~0_combout\ : std_logic;
SIGNAL \Mux58~1_combout\ : std_logic;
SIGNAL \Mux58~3_combout\ : std_logic;
SIGNAL \Mux58~2_combout\ : std_logic;
SIGNAL \Mux58~4_combout\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \Mux10~0_combout\ : std_logic;
SIGNAL \Mux58~5_combout\ : std_logic;
SIGNAL \Mux21~0_combout\ : std_logic;
SIGNAL \Mux14~0_combout\ : std_logic;
SIGNAL \Mux58~6_combout\ : std_logic;
SIGNAL \c~2_combout\ : std_logic;
SIGNAL \msg[3]~input_o\ : std_logic;
SIGNAL \Mux51~0_combout\ : std_logic;
SIGNAL \Mux53~4_combout\ : std_logic;
SIGNAL \c~0_combout\ : std_logic;
SIGNAL \Mux107~0_combout\ : std_logic;
SIGNAL \c~1_combout\ : std_logic;
SIGNAL \c~5_combout\ : std_logic;
SIGNAL \Mux43~0_combout\ : std_logic;
SIGNAL \Mux30~0_combout\ : std_logic;
SIGNAL \Mux24~0_combout\ : std_logic;
SIGNAL \Mux57~2_combout\ : std_logic;
SIGNAL \Mux37~0_combout\ : std_logic;
SIGNAL \Mux57~3_combout\ : std_logic;
SIGNAL \Mux20~0_combout\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \Mux9~0_combout\ : std_logic;
SIGNAL \Mux57~0_combout\ : std_logic;
SIGNAL \Mux13~0_combout\ : std_logic;
SIGNAL \Mux57~1_combout\ : std_logic;
SIGNAL \Mux50~0_combout\ : std_logic;
SIGNAL \c~6_combout\ : std_logic;
SIGNAL \c~7_combout\ : std_logic;
SIGNAL \c~8_combout\ : std_logic;
SIGNAL \Mux63~0_combout\ : std_logic;
SIGNAL \Mux68~0_combout\ : std_logic;
SIGNAL \Mux107~3_combout\ : std_logic;
SIGNAL \Mux88~0_combout\ : std_logic;
SIGNAL \Mux81~0_combout\ : std_logic;
SIGNAL \Mux107~4_combout\ : std_logic;
SIGNAL \Mux96~0_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Add2~0_combout\ : std_logic;
SIGNAL \Add2~1_combout\ : std_logic;
SIGNAL \Mux74~0_combout\ : std_logic;
SIGNAL \c~10_combout\ : std_logic;
SIGNAL \c~11_combout\ : std_logic;
SIGNAL \c~9_combout\ : std_logic;
SIGNAL \c~12_combout\ : std_logic;
SIGNAL \c~19_combout\ : std_logic;
SIGNAL \c~17_combout\ : std_logic;
SIGNAL \c~16_combout\ : std_logic;
SIGNAL \c~18_combout\ : std_logic;
SIGNAL \c~15_combout\ : std_logic;
SIGNAL \c~20_combout\ : std_logic;
SIGNAL \Mux49~0_combout\ : std_logic;
SIGNAL \c~30_combout\ : std_logic;
SIGNAL \c~21_combout\ : std_logic;
SIGNAL \c~31_combout\ : std_logic;
SIGNAL \c~22_combout\ : std_logic;
SIGNAL \Mux95~0_combout\ : std_logic;
SIGNAL \Mux62~0_combout\ : std_logic;
SIGNAL \Mux67~0_combout\ : std_logic;
SIGNAL \Mux73~0_combout\ : std_logic;
SIGNAL \Mux80~0_combout\ : std_logic;
SIGNAL \c~24_combout\ : std_logic;
SIGNAL \c~23_combout\ : std_logic;
SIGNAL \c~25_combout\ : std_logic;
SIGNAL \c~26_combout\ : std_logic;
SIGNAL \c~27_combout\ : std_logic;
SIGNAL \c~28_combout\ : std_logic;
SIGNAL \Mux87~0_combout\ : std_logic;
SIGNAL \c~29_combout\ : std_logic;
SIGNAL \c~32_combout\ : std_logic;
SIGNAL \Mux29~0_combout\ : std_logic;
SIGNAL \Mux39~0_combout\ : std_logic;
SIGNAL \c~13_combout\ : std_logic;
SIGNAL \Mux42~0_combout\ : std_logic;
SIGNAL \Mux36~0_combout\ : std_logic;
SIGNAL \c~14_combout\ : std_logic;
SIGNAL \c~33_combout\ : std_logic;
SIGNAL \Mux34~0_combout\ : std_logic;
SIGNAL \Mux18~0_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Mux7~0_combout\ : std_logic;
SIGNAL \c~40_combout\ : std_logic;
SIGNAL \c~41_combout\ : std_logic;
SIGNAL \Mux48~0_combout\ : std_logic;
SIGNAL \Mux66~0_combout\ : std_logic;
SIGNAL \c~42_combout\ : std_logic;
SIGNAL \c~43_combout\ : std_logic;
SIGNAL \Mux61~0_combout\ : std_logic;
SIGNAL \c~44_combout\ : std_logic;
SIGNAL \Mux94~0_combout\ : std_logic;
SIGNAL \c~45_combout\ : std_logic;
SIGNAL \c~46_combout\ : std_logic;
SIGNAL \c~47_combout\ : std_logic;
SIGNAL \c~34_combout\ : std_logic;
SIGNAL \c~38_combout\ : std_logic;
SIGNAL \c~36_combout\ : std_logic;
SIGNAL \c~35_combout\ : std_logic;
SIGNAL \Add0~1_combout\ : std_logic;
SIGNAL \c~37_combout\ : std_logic;
SIGNAL \c~39_combout\ : std_logic;
SIGNAL \c~48_combout\ : std_logic;
SIGNAL \Mux107~5_combout\ : std_logic;
SIGNAL \Mux107~6_combout\ : std_logic;
SIGNAL \Mux107~15_combout\ : std_logic;
SIGNAL \Mux107~16_combout\ : std_logic;
SIGNAL \Mux107~8_combout\ : std_logic;
SIGNAL \Mux107~7_combout\ : std_logic;
SIGNAL \Mux107~9_combout\ : std_logic;
SIGNAL \Mux107~10_combout\ : std_logic;
SIGNAL \Mux47~0_combout\ : std_logic;
SIGNAL \Mux54~6_combout\ : std_logic;
SIGNAL \Mux40~0_combout\ : std_logic;
SIGNAL \Mux54~3_combout\ : std_logic;
SIGNAL \Mux27~0_combout\ : std_logic;
SIGNAL \Mux54~4_combout\ : std_logic;
SIGNAL \c~49_combout\ : std_logic;
SIGNAL \Mux11~0_combout\ : std_logic;
SIGNAL \Mux54~2_combout\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux1~1_combout\ : std_logic;
SIGNAL \Mux54~5_combout\ : std_logic;
SIGNAL \c~50_combout\ : std_logic;
SIGNAL \c~51_combout\ : std_logic;
SIGNAL \Mux53~14_combout\ : std_logic;
SIGNAL \Mux53~15_combout\ : std_logic;
SIGNAL \Mux46~1_combout\ : std_logic;
SIGNAL \Mux53~9_combout\ : std_logic;
SIGNAL \Mux53~6_combout\ : std_logic;
SIGNAL \Mux53~12_combout\ : std_logic;
SIGNAL \Mux46~0_combout\ : std_logic;
SIGNAL \Mux53~7_combout\ : std_logic;
SIGNAL \Mux53~13_combout\ : std_logic;
SIGNAL \Mux53~8_combout\ : std_logic;
SIGNAL \Mux53~10_combout\ : std_logic;
SIGNAL \Mux53~5_combout\ : std_logic;
SIGNAL \Mux53~11_combout\ : std_logic;
SIGNAL \Mux45~0_combout\ : std_logic;
SIGNAL \Mux52~7_combout\ : std_logic;
SIGNAL \Mux56~1_combout\ : std_logic;
SIGNAL \Mux52~3_combout\ : std_logic;
SIGNAL \Mux52~2_combout\ : std_logic;
SIGNAL \Mux52~4_combout\ : std_logic;
SIGNAL \Mux52~5_combout\ : std_logic;
SIGNAL \Mux26~0_combout\ : std_logic;
SIGNAL \Mux56~0_combout\ : std_logic;
SIGNAL \Mux52~6_combout\ : std_logic;
SIGNAL \c~52_combout\ : std_logic;
SIGNAL \Mux91~0_combout\ : std_logic;
SIGNAL \Mux70~0_combout\ : std_logic;
SIGNAL \Mux107~13_combout\ : std_logic;
SIGNAL \Mux83~0_combout\ : std_logic;
SIGNAL \Mux76~0_combout\ : std_logic;
SIGNAL \Mux107~11_combout\ : std_logic;
SIGNAL \Mux107~12_combout\ : std_logic;
SIGNAL \Mux107~14_combout\ : std_logic;
SIGNAL \c~53_combout\ : std_logic;
SIGNAL \c~54_combout\ : std_logic;
SIGNAL \c~55_combout\ : std_logic;

BEGIN

ww_msg <= msg;
ww_idx <= idx;
ch <= ww_ch;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: IOOBUF_X34_Y17_N23
\ch[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c~5_combout\,
	devoe => ww_devoe,
	o => \ch[0]~output_o\);

-- Location: IOOBUF_X34_Y9_N16
\ch[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c~12_combout\,
	devoe => ww_devoe,
	o => \ch[1]~output_o\);

-- Location: IOOBUF_X34_Y17_N2
\ch[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c~33_combout\,
	devoe => ww_devoe,
	o => \ch[2]~output_o\);

-- Location: IOOBUF_X16_Y24_N2
\ch[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c~48_combout\,
	devoe => ww_devoe,
	o => \ch[3]~output_o\);

-- Location: IOOBUF_X23_Y24_N16
\ch[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c~51_combout\,
	devoe => ww_devoe,
	o => \ch[4]~output_o\);

-- Location: IOOBUF_X23_Y0_N16
\ch[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux53~11_combout\,
	devoe => ww_devoe,
	o => \ch[5]~output_o\);

-- Location: IOOBUF_X18_Y24_N23
\ch[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c~53_combout\,
	devoe => ww_devoe,
	o => \ch[6]~output_o\);

-- Location: IOOBUF_X34_Y19_N16
\ch[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c~55_combout\,
	devoe => ww_devoe,
	o => \ch[7]~output_o\);

-- Location: IOIBUF_X13_Y0_N15
\msg[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_msg(1),
	o => \msg[1]~input_o\);

-- Location: IOIBUF_X16_Y24_N8
\idx[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_idx(0),
	o => \idx[0]~input_o\);

-- Location: IOIBUF_X13_Y24_N15
\idx[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_idx(3),
	o => \idx[3]~input_o\);

-- Location: IOIBUF_X25_Y0_N1
\idx[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_idx(1),
	o => \idx[1]~input_o\);

-- Location: IOIBUF_X34_Y18_N1
\idx[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_idx(2),
	o => \idx[2]~input_o\);

-- Location: LCCOMB_X23_Y8_N22
\Mux89~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux89~0_combout\ = (\idx[0]~input_o\ & (!\idx[2]~input_o\ & ((!\idx[1]~input_o\) # (!\idx[3]~input_o\)))) # (!\idx[0]~input_o\ & ((\idx[3]~input_o\ & ((!\idx[2]~input_o\))) # (!\idx[3]~input_o\ & (\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux89~0_combout\);

-- Location: IOIBUF_X23_Y0_N8
\msg[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_msg(0),
	o => \msg[0]~input_o\);

-- Location: LCCOMB_X23_Y8_N18
\Mux64~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux64~0_combout\ = (\idx[0]~input_o\ & ((\idx[1]~input_o\ & (!\idx[3]~input_o\)) # (!\idx[1]~input_o\ & ((!\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux64~0_combout\);

-- Location: IOIBUF_X34_Y10_N8
\msg[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_msg(2),
	o => \msg[2]~input_o\);

-- Location: LCCOMB_X23_Y8_N0
\Mux69~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux69~0_combout\ = (\idx[2]~input_o\ & ((\idx[3]~input_o\) # (\idx[0]~input_o\ $ (!\idx[1]~input_o\)))) # (!\idx[2]~input_o\ & (\idx[0]~input_o\ & ((!\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux69~0_combout\);

-- Location: LCCOMB_X23_Y8_N4
\Mux107~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~1_combout\ = (\msg[0]~input_o\ & (((\msg[2]~input_o\) # (!\Mux69~0_combout\)))) # (!\msg[0]~input_o\ & (\Mux64~0_combout\ & (!\msg[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \Mux64~0_combout\,
	datac => \msg[2]~input_o\,
	datad => \Mux69~0_combout\,
	combout => \Mux107~1_combout\);

-- Location: LCCOMB_X23_Y8_N6
\Mux82~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux82~0_combout\ = (\idx[2]~input_o\ & ((\idx[0]~input_o\ & ((\idx[3]~input_o\) # (!\idx[1]~input_o\))) # (!\idx[0]~input_o\ & ((\idx[1]~input_o\))))) # (!\idx[2]~input_o\ & (\idx[3]~input_o\ $ (((\idx[0]~input_o\ & \idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux82~0_combout\);

-- Location: LCCOMB_X23_Y8_N16
\Mux107~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~2_combout\ = (\Mux107~1_combout\ & ((\Mux89~0_combout\) # ((!\msg[2]~input_o\)))) # (!\Mux107~1_combout\ & (((\msg[2]~input_o\ & !\Mux82~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux89~0_combout\,
	datab => \Mux107~1_combout\,
	datac => \msg[2]~input_o\,
	datad => \Mux82~0_combout\,
	combout => \Mux107~2_combout\);

-- Location: IOIBUF_X0_Y21_N8
\idx[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_idx(4),
	o => \idx[4]~input_o\);

-- Location: LCCOMB_X23_Y8_N10
\Mux97~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux97~0_combout\ = (\idx[0]~input_o\ & (((!\idx[2]~input_o\) # (!\idx[1]~input_o\)))) # (!\idx[0]~input_o\ & (\idx[3]~input_o\ & ((!\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux97~0_combout\);

-- Location: LCCOMB_X23_Y8_N8
\Mux75~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux75~0_combout\ = (\idx[3]~input_o\ & (\idx[0]~input_o\ $ (((!\idx[2]~input_o\))))) # (!\idx[3]~input_o\ & (\idx[0]~input_o\ & (!\idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101001000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux75~0_combout\);

-- Location: LCCOMB_X23_Y8_N12
\c~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~3_combout\ = (\msg[0]~input_o\ & (((!\Mux75~0_combout\ & !\msg[2]~input_o\)))) # (!\msg[0]~input_o\ & (!\Mux97~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux97~0_combout\,
	datab => \Mux75~0_combout\,
	datac => \msg[2]~input_o\,
	datad => \msg[0]~input_o\,
	combout => \c~3_combout\);

-- Location: LCCOMB_X23_Y8_N26
\c~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~4_combout\ = (\idx[4]~input_o\ & ((\msg[1]~input_o\ & ((\c~3_combout\))) # (!\msg[1]~input_o\ & (\Mux107~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux107~2_combout\,
	datac => \idx[4]~input_o\,
	datad => \c~3_combout\,
	combout => \c~4_combout\);

-- Location: LCCOMB_X19_Y15_N14
\Mux58~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux58~0_combout\ = (\idx[0]~input_o\ & (!\idx[1]~input_o\ & (\msg[1]~input_o\ $ (!\msg[0]~input_o\)))) # (!\idx[0]~input_o\ & ((\msg[0]~input_o\ & (!\msg[1]~input_o\)) # (!\msg[0]~input_o\ & ((\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100101010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \msg[1]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \msg[0]~input_o\,
	combout => \Mux58~0_combout\);

-- Location: LCCOMB_X19_Y15_N16
\Mux58~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux58~1_combout\ = (\idx[0]~input_o\ & (\idx[1]~input_o\ & !\msg[0]~input_o\)) # (!\idx[0]~input_o\ & (!\idx[1]~input_o\ & \msg[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \msg[0]~input_o\,
	combout => \Mux58~1_combout\);

-- Location: LCCOMB_X19_Y15_N12
\Mux58~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux58~3_combout\ = (!\idx[3]~input_o\ & ((\msg[1]~input_o\ & ((\Mux58~1_combout\) # (!\Mux58~0_combout\))) # (!\msg[1]~input_o\ & (\Mux58~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \Mux58~0_combout\,
	datad => \Mux58~1_combout\,
	combout => \Mux58~3_combout\);

-- Location: LCCOMB_X19_Y15_N18
\Mux58~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux58~2_combout\ = (\idx[3]~input_o\ & (!\msg[1]~input_o\ & (\Mux58~0_combout\ $ (!\Mux58~1_combout\)))) # (!\idx[3]~input_o\ & ((\Mux58~0_combout\ & ((!\Mux58~1_combout\) # (!\msg[1]~input_o\))) # (!\Mux58~0_combout\ & ((\Mux58~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001100110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \Mux58~0_combout\,
	datad => \Mux58~1_combout\,
	combout => \Mux58~2_combout\);

-- Location: LCCOMB_X19_Y15_N30
\Mux58~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux58~4_combout\ = (\idx[2]~input_o\ & (\Mux58~3_combout\)) # (!\idx[2]~input_o\ & ((\Mux58~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux58~3_combout\,
	datab => \idx[2]~input_o\,
	datad => \Mux58~2_combout\,
	combout => \Mux58~4_combout\);

-- Location: LCCOMB_X24_Y11_N28
\Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = (\idx[3]~input_o\ & ((\idx[2]~input_o\ & (!\idx[0]~input_o\ & !\idx[1]~input_o\)) # (!\idx[2]~input_o\ & ((\idx[1]~input_o\))))) # (!\idx[3]~input_o\ & (\idx[0]~input_o\ $ (((!\idx[2]~input_o\ & \idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001101011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux5~0_combout\);

-- Location: LCCOMB_X24_Y11_N2
\Mux10~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux10~0_combout\ = (\idx[3]~input_o\) # ((\idx[2]~input_o\ & (!\idx[0]~input_o\)) # (!\idx[2]~input_o\ & (\idx[0]~input_o\ & \idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux10~0_combout\);

-- Location: LCCOMB_X24_Y11_N22
\Mux58~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux58~5_combout\ = (\msg[1]~input_o\ & (((\msg[0]~input_o\)))) # (!\msg[1]~input_o\ & ((\msg[0]~input_o\ & ((!\Mux10~0_combout\))) # (!\msg[0]~input_o\ & (\Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux5~0_combout\,
	datac => \msg[0]~input_o\,
	datad => \Mux10~0_combout\,
	combout => \Mux58~5_combout\);

-- Location: LCCOMB_X24_Y11_N16
\Mux21~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux21~0_combout\ = (\idx[3]~input_o\ & ((\idx[2]~input_o\) # ((\idx[1]~input_o\)))) # (!\idx[3]~input_o\ & ((\idx[0]~input_o\ & (\idx[2]~input_o\)) # (!\idx[0]~input_o\ & ((\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux21~0_combout\);

-- Location: LCCOMB_X24_Y11_N0
\Mux14~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux14~0_combout\ = (\idx[0]~input_o\) # ((\idx[2]~input_o\ & (\idx[3]~input_o\)) # (!\idx[2]~input_o\ & ((\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux14~0_combout\);

-- Location: LCCOMB_X24_Y11_N10
\Mux58~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux58~6_combout\ = (\Mux58~5_combout\ & (((!\msg[1]~input_o\)) # (!\Mux21~0_combout\))) # (!\Mux58~5_combout\ & (((\msg[1]~input_o\ & !\Mux14~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101001111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux58~5_combout\,
	datab => \Mux21~0_combout\,
	datac => \msg[1]~input_o\,
	datad => \Mux14~0_combout\,
	combout => \Mux58~6_combout\);

-- Location: LCCOMB_X19_Y15_N8
\c~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~2_combout\ = (!\idx[4]~input_o\ & ((\msg[2]~input_o\ & (\Mux58~4_combout\)) # (!\msg[2]~input_o\ & ((\Mux58~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux58~4_combout\,
	datab => \Mux58~6_combout\,
	datac => \msg[2]~input_o\,
	datad => \idx[4]~input_o\,
	combout => \c~2_combout\);

-- Location: IOIBUF_X23_Y24_N8
\msg[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_msg(3),
	o => \msg[3]~input_o\);

-- Location: LCCOMB_X22_Y8_N0
\Mux51~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux51~0_combout\ = (\idx[3]~input_o\ & (((\idx[2]~input_o\)))) # (!\idx[3]~input_o\ & ((\idx[0]~input_o\ & ((!\idx[1]~input_o\))) # (!\idx[0]~input_o\ & ((\idx[2]~input_o\) # (\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux51~0_combout\);

-- Location: LCCOMB_X25_Y16_N24
\Mux53~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~4_combout\ = (!\msg[1]~input_o\ & !\msg[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \Mux53~4_combout\);

-- Location: LCCOMB_X19_Y15_N24
\c~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~0_combout\ = (!\msg[0]~input_o\ & (!\Mux51~0_combout\ & (!\idx[4]~input_o\ & \Mux53~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \Mux51~0_combout\,
	datac => \idx[4]~input_o\,
	datad => \Mux53~4_combout\,
	combout => \c~0_combout\);

-- Location: LCCOMB_X19_Y15_N2
\Mux107~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~0_combout\ = (!\msg[0]~input_o\ & (!\idx[3]~input_o\ & (!\idx[0]~input_o\ & \Mux53~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \Mux53~4_combout\,
	combout => \Mux107~0_combout\);

-- Location: LCCOMB_X19_Y15_N4
\c~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~1_combout\ = (\msg[3]~input_o\ & ((\c~0_combout\) # ((\idx[4]~input_o\ & \Mux107~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[3]~input_o\,
	datab => \c~0_combout\,
	datac => \idx[4]~input_o\,
	datad => \Mux107~0_combout\,
	combout => \c~1_combout\);

-- Location: LCCOMB_X19_Y15_N26
\c~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~5_combout\ = (\c~1_combout\) # ((!\msg[3]~input_o\ & ((\c~4_combout\) # (\c~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~4_combout\,
	datab => \c~2_combout\,
	datac => \c~1_combout\,
	datad => \msg[3]~input_o\,
	combout => \c~5_combout\);

-- Location: LCCOMB_X23_Y7_N18
\Mux43~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux43~0_combout\ = (\idx[0]~input_o\ & ((\idx[3]~input_o\ & (\idx[2]~input_o\)) # (!\idx[3]~input_o\ & ((!\idx[1]~input_o\))))) # (!\idx[0]~input_o\ & ((\idx[2]~input_o\) # (\idx[3]~input_o\ $ (\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux43~0_combout\);

-- Location: LCCOMB_X23_Y7_N4
\Mux30~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux30~0_combout\ = (\idx[1]~input_o\ & ((\idx[0]~input_o\ & (!\idx[3]~input_o\ & !\idx[2]~input_o\)) # (!\idx[0]~input_o\ & (\idx[3]~input_o\ $ (\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux30~0_combout\);

-- Location: LCCOMB_X23_Y7_N30
\Mux24~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux24~0_combout\ = (!\idx[3]~input_o\ & (\idx[1]~input_o\ & (\idx[0]~input_o\ $ (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux24~0_combout\);

-- Location: LCCOMB_X23_Y7_N8
\Mux57~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux57~2_combout\ = (\msg[1]~input_o\ & (((\msg[0]~input_o\)))) # (!\msg[1]~input_o\ & ((\msg[0]~input_o\ & (\Mux30~0_combout\)) # (!\msg[0]~input_o\ & ((\Mux24~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux30~0_combout\,
	datac => \msg[0]~input_o\,
	datad => \Mux24~0_combout\,
	combout => \Mux57~2_combout\);

-- Location: LCCOMB_X23_Y7_N10
\Mux37~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux37~0_combout\ = (!\idx[3]~input_o\ & ((\idx[0]~input_o\ & ((\idx[1]~input_o\) # (!\idx[2]~input_o\))) # (!\idx[0]~input_o\ & (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux37~0_combout\);

-- Location: LCCOMB_X23_Y7_N20
\Mux57~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux57~3_combout\ = (\msg[1]~input_o\ & ((\Mux57~2_combout\ & (!\Mux43~0_combout\)) # (!\Mux57~2_combout\ & ((\Mux37~0_combout\))))) # (!\msg[1]~input_o\ & (((\Mux57~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux43~0_combout\,
	datac => \Mux57~2_combout\,
	datad => \Mux37~0_combout\,
	combout => \Mux57~3_combout\);

-- Location: LCCOMB_X23_Y7_N28
\Mux20~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux20~0_combout\ = (\idx[3]~input_o\) # ((\idx[0]~input_o\ & (!\idx[2]~input_o\ & !\idx[1]~input_o\)) # (!\idx[0]~input_o\ & (\idx[2]~input_o\ & \idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux20~0_combout\);

-- Location: LCCOMB_X23_Y7_N24
\Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = (\idx[0]~input_o\ & ((\idx[3]~input_o\) # ((\idx[1]~input_o\)))) # (!\idx[0]~input_o\ & ((\idx[3]~input_o\ & ((\idx[1]~input_o\))) # (!\idx[3]~input_o\ & (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux4~0_combout\);

-- Location: LCCOMB_X23_Y7_N14
\Mux9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux9~0_combout\ = (\idx[3]~input_o\ & ((\idx[2]~input_o\) # ((\idx[0]~input_o\ & \idx[1]~input_o\)))) # (!\idx[3]~input_o\ & (\idx[1]~input_o\ $ (((\idx[0]~input_o\) # (\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux9~0_combout\);

-- Location: LCCOMB_X23_Y7_N26
\Mux57~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux57~0_combout\ = (\msg[0]~input_o\ & (((\msg[1]~input_o\) # (!\Mux9~0_combout\)))) # (!\msg[0]~input_o\ & (\Mux4~0_combout\ & ((!\msg[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \Mux4~0_combout\,
	datac => \Mux9~0_combout\,
	datad => \msg[1]~input_o\,
	combout => \Mux57~0_combout\);

-- Location: LCCOMB_X23_Y7_N12
\Mux13~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux13~0_combout\ = (\idx[0]~input_o\ & (!\idx[3]~input_o\ & ((\idx[1]~input_o\) # (!\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux13~0_combout\);

-- Location: LCCOMB_X23_Y7_N22
\Mux57~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux57~1_combout\ = (\msg[1]~input_o\ & ((\Mux57~0_combout\ & (!\Mux20~0_combout\)) # (!\Mux57~0_combout\ & ((\Mux13~0_combout\))))) # (!\msg[1]~input_o\ & (((\Mux57~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux20~0_combout\,
	datac => \Mux57~0_combout\,
	datad => \Mux13~0_combout\,
	combout => \Mux57~1_combout\);

-- Location: LCCOMB_X23_Y7_N16
\Mux50~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux50~0_combout\ = (\idx[2]~input_o\ & (!\idx[0]~input_o\ & ((!\idx[1]~input_o\)))) # (!\idx[2]~input_o\ & ((\idx[3]~input_o\) # ((\idx[0]~input_o\ & !\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110001011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux50~0_combout\);

-- Location: LCCOMB_X23_Y7_N2
\c~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~6_combout\ = (!\msg[1]~input_o\ & (\Mux50~0_combout\ & (!\msg[0]~input_o\ & \msg[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux50~0_combout\,
	datac => \msg[0]~input_o\,
	datad => \msg[3]~input_o\,
	combout => \c~6_combout\);

-- Location: LCCOMB_X23_Y7_N0
\c~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~7_combout\ = (!\msg[2]~input_o\ & ((\c~6_combout\) # ((\Mux57~1_combout\ & !\msg[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux57~1_combout\,
	datab => \c~6_combout\,
	datac => \msg[2]~input_o\,
	datad => \msg[3]~input_o\,
	combout => \c~7_combout\);

-- Location: LCCOMB_X23_Y7_N6
\c~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~8_combout\ = (\c~7_combout\) # ((!\msg[3]~input_o\ & (\Mux57~3_combout\ & \msg[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[3]~input_o\,
	datab => \Mux57~3_combout\,
	datac => \msg[2]~input_o\,
	datad => \c~7_combout\,
	combout => \c~8_combout\);

-- Location: LCCOMB_X22_Y8_N18
\Mux63~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux63~0_combout\ = (\idx[0]~input_o\ & (!\idx[2]~input_o\ & (!\idx[1]~input_o\ & !\idx[3]~input_o\))) # (!\idx[0]~input_o\ & ((\idx[2]~input_o\ & (!\idx[1]~input_o\ & !\idx[3]~input_o\)) # (!\idx[2]~input_o\ & (\idx[1]~input_o\ $ (\idx[3]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux63~0_combout\);

-- Location: LCCOMB_X22_Y8_N8
\Mux68~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux68~0_combout\ = (\idx[2]~input_o\ & (!\idx[0]~input_o\ & (\idx[1]~input_o\ $ (\idx[3]~input_o\)))) # (!\idx[2]~input_o\ & (!\idx[1]~input_o\ & (\idx[0]~input_o\ $ (\idx[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux68~0_combout\);

-- Location: LCCOMB_X22_Y8_N12
\Mux107~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~3_combout\ = (\msg[0]~input_o\ & (((\Mux68~0_combout\) # (\msg[2]~input_o\)))) # (!\msg[0]~input_o\ & (\Mux63~0_combout\ & ((!\msg[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \Mux63~0_combout\,
	datac => \Mux68~0_combout\,
	datad => \msg[2]~input_o\,
	combout => \Mux107~3_combout\);

-- Location: LCCOMB_X22_Y8_N14
\Mux88~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux88~0_combout\ = (\idx[0]~input_o\ & ((\idx[2]~input_o\) # ((!\idx[1]~input_o\)))) # (!\idx[0]~input_o\ & ((\idx[1]~input_o\ & ((\idx[3]~input_o\))) # (!\idx[1]~input_o\ & (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111010001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux88~0_combout\);

-- Location: LCCOMB_X22_Y8_N6
\Mux81~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux81~0_combout\ = (\idx[0]~input_o\ & (!\idx[2]~input_o\ & ((!\idx[3]~input_o\)))) # (!\idx[0]~input_o\ & (\idx[2]~input_o\ & (!\idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux81~0_combout\);

-- Location: LCCOMB_X22_Y8_N16
\Mux107~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~4_combout\ = (\Mux107~3_combout\ & (((!\Mux88~0_combout\)) # (!\msg[2]~input_o\))) # (!\Mux107~3_combout\ & (\msg[2]~input_o\ & ((\Mux81~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110111000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~3_combout\,
	datab => \msg[2]~input_o\,
	datac => \Mux88~0_combout\,
	datad => \Mux81~0_combout\,
	combout => \Mux107~4_combout\);

-- Location: LCCOMB_X22_Y8_N2
\Mux96~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux96~0_combout\ = (\idx[0]~input_o\ & (((\idx[2]~input_o\ & !\idx[1]~input_o\)) # (!\idx[3]~input_o\))) # (!\idx[0]~input_o\ & (((\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux96~0_combout\);

-- Location: LCCOMB_X18_Y7_N0
\Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = \idx[3]~input_o\ $ (((\idx[2]~input_o\ & (\idx[0]~input_o\ & \idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[3]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Add0~0_combout\);

-- Location: LCCOMB_X13_Y10_N0
\Add2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~0_combout\ = (\idx[2]~input_o\ & (\idx[0]~input_o\ & (\idx[1]~input_o\ & \idx[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Add2~0_combout\);

-- Location: LCCOMB_X13_Y10_N2
\Add2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~1_combout\ = \idx[4]~input_o\ $ (\Add2~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \idx[4]~input_o\,
	datad => \Add2~0_combout\,
	combout => \Add2~1_combout\);

-- Location: LCCOMB_X13_Y10_N4
\Mux74~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux74~0_combout\ = (\idx[0]~input_o\ $ (((\Add0~0_combout\) # (\idx[1]~input_o\)))) # (!\Add2~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \Add2~1_combout\,
	datac => \idx[1]~input_o\,
	datad => \idx[0]~input_o\,
	combout => \Mux74~0_combout\);

-- Location: LCCOMB_X22_Y8_N4
\c~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~10_combout\ = (\msg[0]~input_o\ & (((!\Mux74~0_combout\ & !\msg[2]~input_o\)))) # (!\msg[0]~input_o\ & (\Mux96~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \Mux96~0_combout\,
	datac => \Mux74~0_combout\,
	datad => \msg[2]~input_o\,
	combout => \c~10_combout\);

-- Location: LCCOMB_X21_Y11_N2
\c~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~11_combout\ = (!\msg[3]~input_o\ & ((\msg[1]~input_o\ & ((\c~10_combout\))) # (!\msg[1]~input_o\ & (\Mux107~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux107~4_combout\,
	datac => \msg[3]~input_o\,
	datad => \c~10_combout\,
	combout => \c~11_combout\);

-- Location: LCCOMB_X21_Y11_N0
\c~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~9_combout\ = (\Mux107~0_combout\ & \msg[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~0_combout\,
	datac => \msg[3]~input_o\,
	combout => \c~9_combout\);

-- Location: LCCOMB_X21_Y11_N20
\c~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~12_combout\ = (\idx[4]~input_o\ & (((\c~11_combout\) # (\c~9_combout\)))) # (!\idx[4]~input_o\ & (\c~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~8_combout\,
	datab => \c~11_combout\,
	datac => \idx[4]~input_o\,
	datad => \c~9_combout\,
	combout => \c~12_combout\);

-- Location: LCCOMB_X18_Y7_N18
\c~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~19_combout\ = (\msg[0]~input_o\ & (\idx[1]~input_o\ & (\idx[2]~input_o\ $ (!\idx[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~19_combout\);

-- Location: LCCOMB_X18_Y7_N14
\c~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~17_combout\ = (\idx[2]~input_o\ & (\idx[0]~input_o\ & ((\msg[0]~input_o\) # (!\idx[1]~input_o\)))) # (!\idx[2]~input_o\ & (((\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~17_combout\);

-- Location: LCCOMB_X18_Y7_N4
\c~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~16_combout\ = (\msg[0]~input_o\ & (\idx[2]~input_o\ $ (((!\idx[1]~input_o\) # (!\idx[0]~input_o\))))) # (!\msg[0]~input_o\ & ((\idx[2]~input_o\) # ((\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~16_combout\);

-- Location: LCCOMB_X18_Y7_N8
\c~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~18_combout\ = (\msg[1]~input_o\ & (((\Add0~0_combout\)))) # (!\msg[1]~input_o\ & ((\Add0~0_combout\ & ((\c~16_combout\))) # (!\Add0~0_combout\ & (!\c~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \c~17_combout\,
	datac => \c~16_combout\,
	datad => \Add0~0_combout\,
	combout => \c~18_combout\);

-- Location: LCCOMB_X18_Y7_N10
\c~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~15_combout\ = (\idx[2]~input_o\ & ((\idx[0]~input_o\ & (!\msg[0]~input_o\ & !\idx[1]~input_o\)) # (!\idx[0]~input_o\ & ((!\idx[1]~input_o\) # (!\msg[0]~input_o\))))) # (!\idx[2]~input_o\ & (\idx[0]~input_o\ $ (((\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001101101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~15_combout\);

-- Location: LCCOMB_X18_Y7_N28
\c~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~20_combout\ = (\msg[1]~input_o\ & ((\c~18_combout\ & (\c~19_combout\)) # (!\c~18_combout\ & ((\c~15_combout\))))) # (!\msg[1]~input_o\ & (((\c~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \c~19_combout\,
	datac => \c~18_combout\,
	datad => \c~15_combout\,
	combout => \c~20_combout\);

-- Location: LCCOMB_X22_Y8_N26
\Mux49~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux49~0_combout\ = (\idx[2]~input_o\ & (((\idx[1]~input_o\) # (!\idx[3]~input_o\)) # (!\idx[0]~input_o\))) # (!\idx[2]~input_o\ & (((!\idx[1]~input_o\ & \idx[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux49~0_combout\);

-- Location: LCCOMB_X25_Y16_N4
\c~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~30_combout\ = (!\idx[4]~input_o\ & ((\msg[3]~input_o\) # (\msg[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[4]~input_o\,
	datac => \msg[3]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \c~30_combout\);

-- Location: LCCOMB_X25_Y16_N10
\c~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~21_combout\ = (\msg[3]~input_o\) # (\idx[4]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \msg[3]~input_o\,
	datad => \idx[4]~input_o\,
	combout => \c~21_combout\);

-- Location: LCCOMB_X25_Y16_N14
\c~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~31_combout\ = (\c~21_combout\ & (((!\msg[0]~input_o\ & \Mux53~4_combout\)) # (!\c~30_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~21_combout\,
	datab => \c~30_combout\,
	datac => \msg[0]~input_o\,
	datad => \Mux53~4_combout\,
	combout => \c~31_combout\);

-- Location: LCCOMB_X25_Y16_N28
\c~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~22_combout\ = (\msg[3]~input_o\) # ((!\msg[1]~input_o\ & (\msg[0]~input_o\ & \msg[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \msg[0]~input_o\,
	datac => \msg[3]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \c~22_combout\);

-- Location: LCCOMB_X24_Y11_N4
\Mux95~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux95~0_combout\ = (\idx[2]~input_o\ & ((\idx[1]~input_o\ & ((\idx[0]~input_o\))) # (!\idx[1]~input_o\ & (\idx[3]~input_o\)))) # (!\idx[2]~input_o\ & (\idx[0]~input_o\ $ (((!\idx[3]~input_o\ & \idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000110111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux95~0_combout\);

-- Location: LCCOMB_X19_Y15_N6
\Mux62~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux62~0_combout\ = (\idx[1]~input_o\ & (\idx[3]~input_o\)) # (!\idx[1]~input_o\ & ((\idx[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[1]~input_o\,
	datab => \idx[3]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux62~0_combout\);

-- Location: LCCOMB_X19_Y15_N20
\Mux67~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux67~0_combout\ = (!\idx[2]~input_o\ & ((\idx[0]~input_o\ & (\idx[3]~input_o\ & !\idx[1]~input_o\)) # (!\idx[0]~input_o\ & ((\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux67~0_combout\);

-- Location: LCCOMB_X22_Y16_N10
\Mux73~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux73~0_combout\ = (\idx[0]~input_o\ & (\idx[3]~input_o\ & (!\idx[2]~input_o\))) # (!\idx[0]~input_o\ & (\idx[1]~input_o\ & ((\idx[2]~input_o\) # (!\idx[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux73~0_combout\);

-- Location: LCCOMB_X22_Y16_N16
\Mux80~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux80~0_combout\ = (\idx[3]~input_o\ & ((\idx[0]~input_o\ & ((\idx[1]~input_o\) # (!\idx[2]~input_o\))) # (!\idx[0]~input_o\ & ((\idx[2]~input_o\) # (!\idx[1]~input_o\))))) # (!\idx[3]~input_o\ & (\idx[0]~input_o\ $ (((!\idx[2]~input_o\ & 
-- \idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100101101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux80~0_combout\);

-- Location: LCCOMB_X22_Y16_N14
\c~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~24_combout\ = (\msg[2]~input_o\) # ((!\msg[1]~input_o\ & \msg[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[2]~input_o\,
	datab => \msg[1]~input_o\,
	datad => \msg[0]~input_o\,
	combout => \c~24_combout\);

-- Location: LCCOMB_X22_Y16_N28
\c~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~23_combout\ = \msg[1]~input_o\ $ (!\msg[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \msg[1]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \c~23_combout\);

-- Location: LCCOMB_X22_Y16_N0
\c~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~25_combout\ = (\c~24_combout\ & (((!\Mux80~0_combout\ & !\c~23_combout\)))) # (!\c~24_combout\ & ((\Mux73~0_combout\) # ((\c~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux73~0_combout\,
	datab => \Mux80~0_combout\,
	datac => \c~24_combout\,
	datad => \c~23_combout\,
	combout => \c~25_combout\);

-- Location: LCCOMB_X19_Y15_N0
\c~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~26_combout\ = (\c~25_combout\ & (((!\Mux53~4_combout\)) # (!\Mux62~0_combout\))) # (!\c~25_combout\ & (((\Mux67~0_combout\ & \Mux53~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux62~0_combout\,
	datab => \Mux67~0_combout\,
	datac => \c~25_combout\,
	datad => \Mux53~4_combout\,
	combout => \c~26_combout\);

-- Location: LCCOMB_X25_Y16_N30
\c~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~27_combout\ = (!\msg[3]~input_o\ & ((\msg[0]~input_o\) # (!\msg[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datac => \msg[3]~input_o\,
	datad => \msg[0]~input_o\,
	combout => \c~27_combout\);

-- Location: LCCOMB_X25_Y16_N8
\c~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~28_combout\ = (\c~27_combout\ & (((\c~26_combout\) # (\c~22_combout\)))) # (!\c~27_combout\ & (\Mux95~0_combout\ & ((!\c~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux95~0_combout\,
	datab => \c~26_combout\,
	datac => \c~27_combout\,
	datad => \c~22_combout\,
	combout => \c~28_combout\);

-- Location: LCCOMB_X22_Y8_N28
\Mux87~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux87~0_combout\ = (\idx[1]~input_o\ & (!\idx[0]~input_o\ & (\idx[2]~input_o\ & !\idx[3]~input_o\))) # (!\idx[1]~input_o\ & (\idx[3]~input_o\ $ (((\idx[0]~input_o\ & \idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011101001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux87~0_combout\);

-- Location: LCCOMB_X25_Y16_N18
\c~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~29_combout\ = (\c~22_combout\ & ((\c~28_combout\ & ((\Mux87~0_combout\))) # (!\c~28_combout\ & (\Mux107~0_combout\)))) # (!\c~22_combout\ & (((\c~28_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~0_combout\,
	datab => \c~22_combout\,
	datac => \c~28_combout\,
	datad => \Mux87~0_combout\,
	combout => \c~29_combout\);

-- Location: LCCOMB_X25_Y16_N16
\c~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~32_combout\ = (\c~30_combout\ & (!\Mux49~0_combout\ & (\c~31_combout\))) # (!\c~30_combout\ & (((\c~29_combout\) # (!\c~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux49~0_combout\,
	datab => \c~30_combout\,
	datac => \c~31_combout\,
	datad => \c~29_combout\,
	combout => \c~32_combout\);

-- Location: LCCOMB_X23_Y17_N2
\Mux29~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux29~0_combout\ = (\idx[1]~input_o\ & (\idx[0]~input_o\ & (\idx[3]~input_o\ $ (\idx[2]~input_o\)))) # (!\idx[1]~input_o\ & (\idx[0]~input_o\ $ (((\idx[3]~input_o\) # (\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010110000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux29~0_combout\);

-- Location: LCCOMB_X23_Y17_N12
\Mux39~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux39~0_combout\ = (\idx[0]~input_o\ & (\idx[3]~input_o\)) # (!\idx[0]~input_o\ & ((\idx[1]~input_o\ & (\idx[3]~input_o\)) # (!\idx[1]~input_o\ & ((\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux39~0_combout\);

-- Location: LCCOMB_X23_Y17_N30
\c~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~13_combout\ = (\msg[0]~input_o\ & ((\Mux29~0_combout\) # ((\msg[1]~input_o\)))) # (!\msg[0]~input_o\ & (((!\msg[1]~input_o\ & !\Mux39~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \Mux29~0_combout\,
	datac => \msg[1]~input_o\,
	datad => \Mux39~0_combout\,
	combout => \c~13_combout\);

-- Location: LCCOMB_X23_Y17_N24
\Mux42~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~0_combout\ = (\idx[3]~input_o\ & (((!\idx[2]~input_o\)))) # (!\idx[3]~input_o\ & ((\idx[0]~input_o\ & ((!\idx[2]~input_o\) # (!\idx[1]~input_o\))) # (!\idx[0]~input_o\ & ((\idx[1]~input_o\) # (\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux42~0_combout\);

-- Location: LCCOMB_X23_Y17_N0
\Mux36~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux36~0_combout\ = (\idx[3]~input_o\) # ((\idx[1]~input_o\ & ((!\idx[2]~input_o\))) # (!\idx[1]~input_o\ & ((\idx[0]~input_o\) # (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux36~0_combout\);

-- Location: LCCOMB_X23_Y17_N26
\c~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~14_combout\ = (\c~13_combout\ & ((\Mux42~0_combout\) # ((!\msg[1]~input_o\)))) # (!\c~13_combout\ & (((\msg[1]~input_o\ & !\Mux36~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101011011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~13_combout\,
	datab => \Mux42~0_combout\,
	datac => \msg[1]~input_o\,
	datad => \Mux36~0_combout\,
	combout => \c~14_combout\);

-- Location: LCCOMB_X25_Y16_N2
\c~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~33_combout\ = (\c~32_combout\ & ((\c~20_combout\) # ((\c~21_combout\)))) # (!\c~32_combout\ & (((\c~14_combout\ & !\c~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~20_combout\,
	datab => \c~32_combout\,
	datac => \c~14_combout\,
	datad => \c~21_combout\,
	combout => \c~33_combout\);

-- Location: LCCOMB_X24_Y11_N6
\Mux34~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux34~0_combout\ = (\idx[3]~input_o\) # ((\idx[2]~input_o\) # (\idx[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux34~0_combout\);

-- Location: LCCOMB_X24_Y11_N14
\Mux18~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux18~0_combout\ = (\idx[3]~input_o\ & (!\idx[2]~input_o\ & (\idx[0]~input_o\ $ (\idx[1]~input_o\)))) # (!\idx[3]~input_o\ & (!\idx[0]~input_o\ & (\idx[2]~input_o\ $ (\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux18~0_combout\);

-- Location: LCCOMB_X24_Y11_N26
\Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (\idx[0]~input_o\ & ((\idx[1]~input_o\ & (!\idx[3]~input_o\)) # (!\idx[1]~input_o\ & ((!\idx[2]~input_o\))))) # (!\idx[0]~input_o\ & (!\idx[2]~input_o\ & (\idx[3]~input_o\ $ (\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X24_Y11_N8
\Mux7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux7~0_combout\ = (\idx[3]~input_o\ & (!\idx[2]~input_o\ & ((!\idx[1]~input_o\) # (!\idx[0]~input_o\)))) # (!\idx[3]~input_o\ & (\idx[2]~input_o\ & (\idx[0]~input_o\ $ (\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux7~0_combout\);

-- Location: LCCOMB_X24_Y11_N20
\c~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~40_combout\ = (\msg[0]~input_o\ & (((\Mux7~0_combout\) # (\msg[1]~input_o\)))) # (!\msg[0]~input_o\ & (!\Mux2~0_combout\ & ((!\msg[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux2~0_combout\,
	datab => \msg[0]~input_o\,
	datac => \Mux7~0_combout\,
	datad => \msg[1]~input_o\,
	combout => \c~40_combout\);

-- Location: LCCOMB_X24_Y11_N24
\c~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~41_combout\ = (\msg[1]~input_o\ & ((\c~40_combout\ & ((\Mux18~0_combout\))) # (!\c~40_combout\ & (!\Mux34~0_combout\)))) # (!\msg[1]~input_o\ & (((\c~40_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux34~0_combout\,
	datab => \Mux18~0_combout\,
	datac => \msg[1]~input_o\,
	datad => \c~40_combout\,
	combout => \c~41_combout\);

-- Location: LCCOMB_X22_Y8_N30
\Mux48~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux48~0_combout\ = (\idx[0]~input_o\ & (!\idx[2]~input_o\ & (\idx[1]~input_o\ $ (!\idx[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux48~0_combout\);

-- Location: LCCOMB_X22_Y16_N26
\Mux66~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux66~0_combout\ = (\idx[0]~input_o\ & (!\idx[1]~input_o\ & (\idx[3]~input_o\ $ (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux66~0_combout\);

-- Location: LCCOMB_X22_Y16_N30
\c~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~42_combout\ = (\idx[0]~input_o\ & ((\idx[2]~input_o\ & (\idx[3]~input_o\ & \idx[1]~input_o\)) # (!\idx[2]~input_o\ & ((!\idx[1]~input_o\))))) # (!\idx[0]~input_o\ & ((\idx[3]~input_o\) # ((\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001000111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~42_combout\);

-- Location: LCCOMB_X22_Y16_N24
\c~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~43_combout\ = (\c~23_combout\ & (((!\c~24_combout\)))) # (!\c~23_combout\ & ((\c~42_combout\ & (!\c~24_combout\ & !\idx[1]~input_o\)) # (!\c~42_combout\ & (\c~24_combout\ & \idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~42_combout\,
	datab => \c~23_combout\,
	datac => \c~24_combout\,
	datad => \idx[1]~input_o\,
	combout => \c~43_combout\);

-- Location: LCCOMB_X22_Y16_N20
\Mux61~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux61~0_combout\ = (!\idx[3]~input_o\ & ((\idx[0]~input_o\ & (!\idx[2]~input_o\ & !\idx[1]~input_o\)) # (!\idx[0]~input_o\ & (\idx[2]~input_o\ $ (\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux61~0_combout\);

-- Location: LCCOMB_X25_Y16_N12
\c~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~44_combout\ = (\c~43_combout\ & (((\Mux61~0_combout\) # (!\Mux53~4_combout\)))) # (!\c~43_combout\ & (\Mux66~0_combout\ & ((\Mux53~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux66~0_combout\,
	datab => \c~43_combout\,
	datac => \Mux61~0_combout\,
	datad => \Mux53~4_combout\,
	combout => \c~44_combout\);

-- Location: LCCOMB_X22_Y8_N24
\Mux94~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux94~0_combout\ = (\idx[0]~input_o\ & ((\idx[2]~input_o\ & (\idx[1]~input_o\)) # (!\idx[2]~input_o\ & ((!\idx[3]~input_o\))))) # (!\idx[0]~input_o\ & (!\idx[2]~input_o\ & (\idx[1]~input_o\ & \idx[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux94~0_combout\);

-- Location: LCCOMB_X25_Y16_N6
\c~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~45_combout\ = (\c~27_combout\ & (((\c~22_combout\)))) # (!\c~27_combout\ & ((\c~22_combout\ & (\Mux107~0_combout\)) # (!\c~22_combout\ & ((\Mux94~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~0_combout\,
	datab => \Mux94~0_combout\,
	datac => \c~27_combout\,
	datad => \c~22_combout\,
	combout => \c~45_combout\);

-- Location: LCCOMB_X25_Y16_N0
\c~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~46_combout\ = (\c~27_combout\ & ((\c~45_combout\ & ((\Mux24~0_combout\))) # (!\c~45_combout\ & (\c~44_combout\)))) # (!\c~27_combout\ & (((\c~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~44_combout\,
	datab => \Mux24~0_combout\,
	datac => \c~27_combout\,
	datad => \c~45_combout\,
	combout => \c~46_combout\);

-- Location: LCCOMB_X25_Y16_N26
\c~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~47_combout\ = (\c~30_combout\ & (\Mux48~0_combout\ & (\c~31_combout\))) # (!\c~30_combout\ & (((\c~46_combout\) # (!\c~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001110000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux48~0_combout\,
	datab => \c~30_combout\,
	datac => \c~31_combout\,
	datad => \c~46_combout\,
	combout => \c~47_combout\);

-- Location: LCCOMB_X18_Y7_N22
\c~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~34_combout\ = (\msg[0]~input_o\ & ((\msg[1]~input_o\ & (\idx[0]~input_o\ $ (\idx[1]~input_o\))) # (!\msg[1]~input_o\ & (\idx[0]~input_o\ & \idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~34_combout\);

-- Location: LCCOMB_X18_Y7_N24
\c~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~38_combout\ = (\msg[1]~input_o\ & (\idx[0]~input_o\ & (\msg[0]~input_o\ & \idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~38_combout\);

-- Location: LCCOMB_X18_Y7_N12
\c~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~36_combout\ = (\idx[0]~input_o\ & (!\msg[1]~input_o\ & (\msg[0]~input_o\ & !\idx[1]~input_o\))) # (!\idx[0]~input_o\ & (\idx[1]~input_o\ & (\msg[1]~input_o\ $ (!\msg[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~36_combout\);

-- Location: LCCOMB_X18_Y7_N16
\c~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~35_combout\ = (\idx[0]~input_o\ & (!\msg[0]~input_o\ & ((!\idx[1]~input_o\) # (!\msg[1]~input_o\)))) # (!\idx[0]~input_o\ & ((\msg[0]~input_o\ & ((!\idx[1]~input_o\))) # (!\msg[0]~input_o\ & ((\msg[1]~input_o\) # (\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \c~35_combout\);

-- Location: LCCOMB_X18_Y7_N26
\Add0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~1_combout\ = \idx[2]~input_o\ $ (((\idx[0]~input_o\ & \idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Add0~1_combout\);

-- Location: LCCOMB_X18_Y7_N30
\c~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~37_combout\ = (\Add0~1_combout\ & (((\c~35_combout\) # (\Add0~0_combout\)))) # (!\Add0~1_combout\ & (\c~36_combout\ & ((!\Add0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~36_combout\,
	datab => \c~35_combout\,
	datac => \Add0~1_combout\,
	datad => \Add0~0_combout\,
	combout => \c~37_combout\);

-- Location: LCCOMB_X18_Y7_N2
\c~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~39_combout\ = (\c~37_combout\ & (((\c~38_combout\) # (!\Add0~0_combout\)))) # (!\c~37_combout\ & (\c~34_combout\ & ((\Add0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~34_combout\,
	datab => \c~38_combout\,
	datac => \c~37_combout\,
	datad => \Add0~0_combout\,
	combout => \c~39_combout\);

-- Location: LCCOMB_X25_Y16_N20
\c~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~48_combout\ = (\c~21_combout\ & (((\c~47_combout\)))) # (!\c~21_combout\ & ((\c~47_combout\ & (\c~41_combout\)) # (!\c~47_combout\ & ((\c~39_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~21_combout\,
	datab => \c~41_combout\,
	datac => \c~47_combout\,
	datad => \c~39_combout\,
	combout => \c~48_combout\);

-- Location: LCCOMB_X22_Y16_N18
\Mux107~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~5_combout\ = (\idx[3]~input_o\ & (\msg[2]~input_o\ & (\msg[0]~input_o\ $ (!\idx[0]~input_o\)))) # (!\idx[3]~input_o\ & ((\msg[0]~input_o\ & (!\idx[0]~input_o\)) # (!\msg[0]~input_o\ & (\idx[0]~input_o\ & !\msg[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \msg[0]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \Mux107~5_combout\);

-- Location: LCCOMB_X22_Y16_N12
\Mux107~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~6_combout\ = (\idx[3]~input_o\ & ((\idx[0]~input_o\ & ((\msg[2]~input_o\))) # (!\idx[0]~input_o\ & (\msg[0]~input_o\ & !\msg[2]~input_o\)))) # (!\idx[3]~input_o\ & (\msg[0]~input_o\ $ (((\msg[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \msg[0]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \Mux107~6_combout\);

-- Location: LCCOMB_X22_Y16_N4
\Mux107~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~15_combout\ = (\Mux107~6_combout\ & (\idx[1]~input_o\ $ (\idx[2]~input_o\ $ (!\idx[3]~input_o\)))) # (!\Mux107~6_combout\ & (!\idx[1]~input_o\ & (\idx[2]~input_o\ & !\idx[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~6_combout\,
	datab => \idx[1]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux107~15_combout\);

-- Location: LCCOMB_X22_Y16_N22
\Mux107~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~16_combout\ = (\Mux107~15_combout\ & ((\Mux107~5_combout\ $ (!\idx[1]~input_o\)))) # (!\Mux107~15_combout\ & (\idx[3]~input_o\ & (\Mux107~5_combout\ & !\idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \Mux107~5_combout\,
	datac => \Mux107~15_combout\,
	datad => \idx[1]~input_o\,
	combout => \Mux107~16_combout\);

-- Location: LCCOMB_X22_Y16_N6
\Mux107~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~8_combout\ = (\idx[1]~input_o\ & ((\idx[3]~input_o\ & (!\idx[0]~input_o\ & !\idx[2]~input_o\)) # (!\idx[3]~input_o\ & (\idx[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[2]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux107~8_combout\);

-- Location: LCCOMB_X13_Y10_N14
\Mux107~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~7_combout\ = (\Add0~0_combout\ & (\Add0~1_combout\ & !\msg[2]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \Add0~1_combout\,
	datad => \msg[2]~input_o\,
	combout => \Mux107~7_combout\);

-- Location: LCCOMB_X22_Y16_N8
\Mux107~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~9_combout\ = (\msg[0]~input_o\ & (((\Mux107~7_combout\ & \idx[0]~input_o\)))) # (!\msg[0]~input_o\ & (\Mux107~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~8_combout\,
	datab => \Mux107~7_combout\,
	datac => \idx[0]~input_o\,
	datad => \msg[0]~input_o\,
	combout => \Mux107~9_combout\);

-- Location: LCCOMB_X22_Y16_N2
\Mux107~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~10_combout\ = (\msg[1]~input_o\ & ((\Mux107~9_combout\))) # (!\msg[1]~input_o\ & (\Mux107~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~16_combout\,
	datab => \msg[1]~input_o\,
	datac => \Mux107~9_combout\,
	combout => \Mux107~10_combout\);

-- Location: LCCOMB_X22_Y8_N10
\Mux47~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux47~0_combout\ = (\idx[2]~input_o\ & (!\idx[0]~input_o\ & ((!\idx[3]~input_o\) # (!\idx[1]~input_o\)))) # (!\idx[2]~input_o\ & ((\idx[1]~input_o\ & (!\idx[0]~input_o\)) # (!\idx[1]~input_o\ & ((\idx[3]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011101010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux47~0_combout\);

-- Location: LCCOMB_X21_Y11_N30
\Mux54~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux54~6_combout\ = (!\msg[1]~input_o\ & (\Mux47~0_combout\ & (!\msg[0]~input_o\ & !\msg[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux47~0_combout\,
	datac => \msg[0]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \Mux54~6_combout\);

-- Location: LCCOMB_X24_Y11_N18
\Mux40~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux40~0_combout\ = (\idx[2]~input_o\ & ((\idx[3]~input_o\) # ((!\idx[0]~input_o\)))) # (!\idx[2]~input_o\ & (((\idx[0]~input_o\) # (\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux40~0_combout\);

-- Location: LCCOMB_X24_Y11_N12
\Mux54~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux54~3_combout\ = (\msg[1]~input_o\ & ((\msg[0]~input_o\ & ((\Mux40~0_combout\))) # (!\msg[0]~input_o\ & (\Mux34~0_combout\)))) # (!\msg[1]~input_o\ & (((\msg[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux34~0_combout\,
	datab => \msg[1]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \Mux40~0_combout\,
	combout => \Mux54~3_combout\);

-- Location: LCCOMB_X18_Y7_N6
\Mux27~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux27~0_combout\ = (!\idx[2]~input_o\ & (\idx[1]~input_o\ & (\idx[0]~input_o\ $ (\idx[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[3]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux27~0_combout\);

-- Location: LCCOMB_X21_Y11_N12
\Mux54~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux54~4_combout\ = (\msg[1]~input_o\ & (((!\msg[2]~input_o\)) # (!\Mux54~3_combout\))) # (!\msg[1]~input_o\ & (\Mux54~3_combout\ & (\Mux27~0_combout\ & \msg[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \Mux54~3_combout\,
	datac => \Mux27~0_combout\,
	datad => \msg[2]~input_o\,
	combout => \Mux54~4_combout\);

-- Location: LCCOMB_X21_Y11_N14
\c~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~49_combout\ = (\idx[0]~input_o\ & (!\msg[0]~input_o\ & (\idx[1]~input_o\ & \idx[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \msg[0]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \c~49_combout\);

-- Location: LCCOMB_X21_Y11_N16
\Mux11~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux11~0_combout\ = (\idx[2]~input_o\ & (!\idx[1]~input_o\ & (\idx[0]~input_o\ $ (!\msg[0]~input_o\)))) # (!\idx[2]~input_o\ & (\idx[1]~input_o\ $ (((!\idx[0]~input_o\ & \msg[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \msg[0]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux11~0_combout\);

-- Location: LCCOMB_X21_Y11_N18
\Mux54~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux54~2_combout\ = (\Add0~0_combout\ & (\c~49_combout\)) # (!\Add0~0_combout\ & ((\Mux11~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add0~0_combout\,
	datac => \c~49_combout\,
	datad => \Mux11~0_combout\,
	combout => \Mux54~2_combout\);

-- Location: LCCOMB_X18_Y7_N20
\Add0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = \idx[0]~input_o\ $ (\idx[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Add0~2_combout\);

-- Location: LCCOMB_X13_Y10_N24
\Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (\Add0~2_combout\ & (!\Add0~1_combout\ & (\Add0~0_combout\ $ (\msg[0]~input_o\)))) # (!\Add0~2_combout\ & (!\Add0~0_combout\ & ((\Add0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \msg[0]~input_o\,
	datac => \Add0~2_combout\,
	datad => \Add0~1_combout\,
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X13_Y10_N10
\Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux1~1_combout\ = (\Mux1~0_combout\ & \idx[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mux1~0_combout\,
	datad => \idx[0]~input_o\,
	combout => \Mux1~1_combout\);

-- Location: LCCOMB_X21_Y11_N6
\Mux54~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux54~5_combout\ = (\Mux54~4_combout\ & ((\Mux54~2_combout\) # ((\msg[2]~input_o\)))) # (!\Mux54~4_combout\ & (((\Mux1~1_combout\ & !\msg[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux54~4_combout\,
	datab => \Mux54~2_combout\,
	datac => \Mux1~1_combout\,
	datad => \msg[2]~input_o\,
	combout => \Mux54~5_combout\);

-- Location: LCCOMB_X21_Y11_N24
\c~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~50_combout\ = (\idx[4]~input_o\ & (((\msg[3]~input_o\)))) # (!\idx[4]~input_o\ & ((\msg[3]~input_o\ & (\Mux54~6_combout\)) # (!\msg[3]~input_o\ & ((\Mux54~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux54~6_combout\,
	datab => \idx[4]~input_o\,
	datac => \msg[3]~input_o\,
	datad => \Mux54~5_combout\,
	combout => \c~50_combout\);

-- Location: LCCOMB_X21_Y11_N10
\c~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~51_combout\ = (\idx[4]~input_o\ & ((\c~50_combout\ & (\Mux107~0_combout\)) # (!\c~50_combout\ & ((\Mux107~10_combout\))))) # (!\idx[4]~input_o\ & (((\c~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~0_combout\,
	datab => \idx[4]~input_o\,
	datac => \Mux107~10_combout\,
	datad => \c~50_combout\,
	combout => \c~51_combout\);

-- Location: LCCOMB_X13_Y10_N12
\Mux53~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~14_combout\ = (\idx[1]~input_o\ & (!\idx[2]~input_o\ & ((\idx[0]~input_o\) # (!\msg[1]~input_o\)))) # (!\idx[1]~input_o\ & (\msg[1]~input_o\ $ (((\idx[2]~input_o\) # (\idx[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000101011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \msg[1]~input_o\,
	combout => \Mux53~14_combout\);

-- Location: LCCOMB_X13_Y10_N22
\Mux53~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~15_combout\ = (\Mux53~14_combout\ & ((\idx[1]~input_o\ $ (\idx[3]~input_o\)) # (!\msg[1]~input_o\))) # (!\Mux53~14_combout\ & (((\idx[1]~input_o\ & \idx[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux53~14_combout\,
	datab => \msg[1]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux53~15_combout\);

-- Location: LCCOMB_X13_Y10_N26
\Mux46~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux46~1_combout\ = (\idx[2]~input_o\ & (\idx[0]~input_o\ & (\idx[1]~input_o\ & \idx[3]~input_o\))) # (!\idx[2]~input_o\ & (!\idx[0]~input_o\ & (!\idx[1]~input_o\ & !\idx[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[2]~input_o\,
	datab => \idx[0]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux46~1_combout\);

-- Location: LCCOMB_X13_Y10_N20
\Mux53~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~9_combout\ = (((\msg[2]~input_o\ & \msg[1]~input_o\)) # (!\Add2~1_combout\)) # (!\Mux46~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[2]~input_o\,
	datab => \msg[1]~input_o\,
	datac => \Mux46~1_combout\,
	datad => \Add2~1_combout\,
	combout => \Mux53~9_combout\);

-- Location: LCCOMB_X13_Y10_N28
\Mux53~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~6_combout\ = (\Add0~0_combout\ & (((\msg[2]~input_o\)) # (!\msg[1]~input_o\))) # (!\Add0~0_combout\ & (((\Add0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \msg[1]~input_o\,
	datac => \Add0~2_combout\,
	datad => \msg[2]~input_o\,
	combout => \Mux53~6_combout\);

-- Location: LCCOMB_X13_Y10_N8
\Mux53~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~12_combout\ = (\Mux53~6_combout\) # ((\Add0~1_combout\) # (\Add2~0_combout\ $ (\idx[4]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add2~0_combout\,
	datab => \Mux53~6_combout\,
	datac => \idx[4]~input_o\,
	datad => \Add0~1_combout\,
	combout => \Mux53~12_combout\);

-- Location: LCCOMB_X13_Y10_N30
\Mux46~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux46~0_combout\ = (!\Add0~0_combout\ & (!\Add2~1_combout\ & (!\Add0~2_combout\ & !\Add0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \Add2~1_combout\,
	datac => \Add0~2_combout\,
	datad => \Add0~1_combout\,
	combout => \Mux46~0_combout\);

-- Location: LCCOMB_X23_Y17_N20
\Mux53~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~7_combout\ = (\msg[1]~input_o\ & (((\idx[3]~input_o\)))) # (!\msg[1]~input_o\ & (\Mux39~0_combout\ & ((\msg[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux39~0_combout\,
	datab => \idx[3]~input_o\,
	datac => \msg[1]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \Mux53~7_combout\);

-- Location: LCCOMB_X13_Y10_N18
\Mux53~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~13_combout\ = (\Mux53~7_combout\) # ((!\Mux46~0_combout\ & (!\msg[1]~input_o\ & !\msg[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux46~0_combout\,
	datab => \msg[1]~input_o\,
	datac => \Mux53~7_combout\,
	datad => \msg[2]~input_o\,
	combout => \Mux53~13_combout\);

-- Location: LCCOMB_X13_Y10_N16
\Mux53~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~8_combout\ = (\idx[4]~input_o\ & (((\msg[0]~input_o\)))) # (!\idx[4]~input_o\ & ((\msg[0]~input_o\ & (\Mux53~12_combout\)) # (!\msg[0]~input_o\ & ((\Mux53~13_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[4]~input_o\,
	datab => \Mux53~12_combout\,
	datac => \msg[0]~input_o\,
	datad => \Mux53~13_combout\,
	combout => \Mux53~8_combout\);

-- Location: LCCOMB_X13_Y10_N6
\Mux53~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~10_combout\ = (\idx[4]~input_o\ & ((\Mux53~8_combout\ & ((\Mux53~9_combout\))) # (!\Mux53~8_combout\ & (\Mux53~15_combout\)))) # (!\idx[4]~input_o\ & (((\Mux53~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux53~15_combout\,
	datab => \Mux53~9_combout\,
	datac => \idx[4]~input_o\,
	datad => \Mux53~8_combout\,
	combout => \Mux53~10_combout\);

-- Location: LCCOMB_X21_Y11_N28
\Mux53~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~5_combout\ = (!\idx[4]~input_o\ & ((\idx[1]~input_o\) # (\idx[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \idx[4]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux53~5_combout\);

-- Location: LCCOMB_X21_Y11_N22
\Mux53~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux53~11_combout\ = (\msg[3]~input_o\ & (((\Mux53~5_combout\)) # (!\Mux107~0_combout\))) # (!\msg[3]~input_o\ & (((\Mux53~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~0_combout\,
	datab => \Mux53~10_combout\,
	datac => \msg[3]~input_o\,
	datad => \Mux53~5_combout\,
	combout => \Mux53~11_combout\);

-- Location: LCCOMB_X19_Y15_N10
\Mux45~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~0_combout\ = (\idx[2]~input_o\ & ((\idx[3]~input_o\ & ((\idx[1]~input_o\))) # (!\idx[3]~input_o\ & (\idx[0]~input_o\ & !\idx[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux45~0_combout\);

-- Location: LCCOMB_X19_Y15_N22
\Mux52~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux52~7_combout\ = (\Mux45~0_combout\) # ((\msg[2]~input_o\) # ((\msg[1]~input_o\) # (\msg[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux45~0_combout\,
	datab => \msg[2]~input_o\,
	datac => \msg[1]~input_o\,
	datad => \msg[0]~input_o\,
	combout => \Mux52~7_combout\);

-- Location: LCCOMB_X23_Y17_N10
\Mux56~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux56~1_combout\ = (\msg[0]~input_o\ & ((\Mux39~0_combout\))) # (!\msg[0]~input_o\ & (\idx[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \idx[3]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \Mux39~0_combout\,
	combout => \Mux56~1_combout\);

-- Location: LCCOMB_X23_Y17_N28
\Mux52~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux52~3_combout\ = (\msg[0]~input_o\ & ((\idx[1]~input_o\ & (!\idx[0]~input_o\)) # (!\idx[1]~input_o\ & ((!\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[1]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux52~3_combout\);

-- Location: LCCOMB_X23_Y17_N18
\Mux52~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux52~2_combout\ = (\msg[0]~input_o\ & (!\idx[0]~input_o\ & (\idx[1]~input_o\ & \idx[2]~input_o\))) # (!\msg[0]~input_o\ & (\idx[2]~input_o\ $ (((\idx[0]~input_o\) # (\idx[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[1]~input_o\,
	datac => \msg[0]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux52~2_combout\);

-- Location: LCCOMB_X23_Y17_N22
\Mux52~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux52~4_combout\ = (\Mux52~3_combout\ & ((\msg[1]~input_o\ & ((\Mux52~2_combout\))) # (!\msg[1]~input_o\ & (\idx[3]~input_o\)))) # (!\Mux52~3_combout\ & (\idx[3]~input_o\ & ((\msg[1]~input_o\) # (!\Mux52~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \Mux52~3_combout\,
	datac => \msg[1]~input_o\,
	datad => \Mux52~2_combout\,
	combout => \Mux52~4_combout\);

-- Location: LCCOMB_X23_Y17_N16
\Mux52~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux52~5_combout\ = (\msg[2]~input_o\ & ((\msg[1]~input_o\))) # (!\msg[2]~input_o\ & (!\Mux52~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux52~4_combout\,
	datac => \msg[1]~input_o\,
	datad => \msg[2]~input_o\,
	combout => \Mux52~5_combout\);

-- Location: LCCOMB_X23_Y17_N6
\Mux26~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux26~0_combout\ = (\idx[2]~input_o\ & ((\idx[1]~input_o\ & ((\idx[3]~input_o\))) # (!\idx[1]~input_o\ & (\idx[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux26~0_combout\);

-- Location: LCCOMB_X23_Y17_N8
\Mux56~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux56~0_combout\ = (\msg[0]~input_o\ & ((\Mux26~0_combout\))) # (!\msg[0]~input_o\ & (\Mux39~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux39~0_combout\,
	datac => \msg[0]~input_o\,
	datad => \Mux26~0_combout\,
	combout => \Mux56~0_combout\);

-- Location: LCCOMB_X23_Y17_N4
\Mux52~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux52~6_combout\ = (\Mux52~5_combout\ & (((!\msg[2]~input_o\)) # (!\Mux56~1_combout\))) # (!\Mux52~5_combout\ & (((!\Mux56~0_combout\ & \msg[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux56~1_combout\,
	datab => \Mux52~5_combout\,
	datac => \Mux56~0_combout\,
	datad => \msg[2]~input_o\,
	combout => \Mux52~6_combout\);

-- Location: LCCOMB_X19_Y15_N28
\c~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~52_combout\ = (\idx[4]~input_o\ & (((\msg[3]~input_o\)))) # (!\idx[4]~input_o\ & ((\msg[3]~input_o\ & (!\Mux52~7_combout\)) # (!\msg[3]~input_o\ & ((\Mux52~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux52~7_combout\,
	datab => \idx[4]~input_o\,
	datac => \Mux52~6_combout\,
	datad => \msg[3]~input_o\,
	combout => \c~52_combout\);

-- Location: LCCOMB_X23_Y8_N28
\Mux91~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux91~0_combout\ = (\idx[0]~input_o\ & ((\idx[1]~input_o\ $ (\idx[2]~input_o\)))) # (!\idx[0]~input_o\ & ((\idx[3]~input_o\ & ((!\idx[2]~input_o\) # (!\idx[1]~input_o\))) # (!\idx[3]~input_o\ & ((\idx[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111111100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux91~0_combout\);

-- Location: LCCOMB_X24_Y11_N30
\Mux70~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux70~0_combout\ = (\idx[3]~input_o\ & (\idx[1]~input_o\ & (\idx[2]~input_o\ $ (!\idx[0]~input_o\)))) # (!\idx[3]~input_o\ & (\idx[2]~input_o\ & (\idx[0]~input_o\ & !\idx[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[3]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[0]~input_o\,
	datad => \idx[1]~input_o\,
	combout => \Mux70~0_combout\);

-- Location: LCCOMB_X23_Y8_N20
\Mux107~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~13_combout\ = (\Mux70~0_combout\) # (\msg[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mux70~0_combout\,
	datac => \msg[2]~input_o\,
	combout => \Mux107~13_combout\);

-- Location: LCCOMB_X22_Y8_N20
\Mux83~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux83~0_combout\ = (\idx[2]~input_o\ & ((\idx[0]~input_o\ & ((\idx[1]~input_o\) # (\idx[3]~input_o\))) # (!\idx[0]~input_o\ & (\idx[1]~input_o\ $ (!\idx[3]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100010000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[2]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[3]~input_o\,
	combout => \Mux83~0_combout\);

-- Location: LCCOMB_X23_Y8_N30
\Mux76~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux76~0_combout\ = (\idx[1]~input_o\ & (((\idx[3]~input_o\ & \idx[2]~input_o\)))) # (!\idx[1]~input_o\ & (\idx[0]~input_o\ & (\idx[3]~input_o\ $ (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \idx[0]~input_o\,
	datab => \idx[3]~input_o\,
	datac => \idx[1]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux76~0_combout\);

-- Location: LCCOMB_X23_Y8_N24
\Mux107~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~11_combout\ = (\msg[2]~input_o\ & (\Mux76~0_combout\)) # (!\msg[2]~input_o\ & (((\idx[3]~input_o\) # (\idx[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux76~0_combout\,
	datab => \idx[3]~input_o\,
	datac => \msg[2]~input_o\,
	datad => \idx[2]~input_o\,
	combout => \Mux107~11_combout\);

-- Location: LCCOMB_X23_Y8_N2
\Mux107~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~12_combout\ = (\msg[0]~input_o\ & (((\msg[1]~input_o\)) # (!\Mux83~0_combout\))) # (!\msg[0]~input_o\ & (((!\msg[1]~input_o\ & !\Mux107~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[0]~input_o\,
	datab => \Mux83~0_combout\,
	datac => \msg[1]~input_o\,
	datad => \Mux107~11_combout\,
	combout => \Mux107~12_combout\);

-- Location: LCCOMB_X23_Y8_N14
\Mux107~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux107~14_combout\ = (\msg[1]~input_o\ & ((\Mux107~12_combout\ & ((!\Mux107~13_combout\))) # (!\Mux107~12_combout\ & (!\Mux91~0_combout\)))) # (!\msg[1]~input_o\ & (((\Mux107~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux91~0_combout\,
	datab => \Mux107~13_combout\,
	datac => \msg[1]~input_o\,
	datad => \Mux107~12_combout\,
	combout => \Mux107~14_combout\);

-- Location: LCCOMB_X21_Y11_N8
\c~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~53_combout\ = (\c~52_combout\ & ((\Mux107~0_combout\) # ((!\idx[4]~input_o\)))) # (!\c~52_combout\ & (((\idx[4]~input_o\ & \Mux107~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux107~0_combout\,
	datab => \c~52_combout\,
	datac => \idx[4]~input_o\,
	datad => \Mux107~14_combout\,
	combout => \c~53_combout\);

-- Location: LCCOMB_X21_Y11_N26
\c~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~54_combout\ = (\msg[1]~input_o\ & (\idx[4]~input_o\ & !\msg[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \msg[1]~input_o\,
	datab => \idx[4]~input_o\,
	datac => \msg[3]~input_o\,
	combout => \c~54_combout\);

-- Location: LCCOMB_X21_Y11_N4
\c~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \c~55_combout\ = (\c~54_combout\ & (\c~49_combout\ & (\idx[4]~input_o\ $ (\Add2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c~54_combout\,
	datab => \idx[4]~input_o\,
	datac => \c~49_combout\,
	datad => \Add2~0_combout\,
	combout => \c~55_combout\);

ww_ch(0) <= \ch[0]~output_o\;

ww_ch(1) <= \ch[1]~output_o\;

ww_ch(2) <= \ch[2]~output_o\;

ww_ch(3) <= \ch[3]~output_o\;

ww_ch(4) <= \ch[4]~output_o\;

ww_ch(5) <= \ch[5]~output_o\;

ww_ch(6) <= \ch[6]~output_o\;

ww_ch(7) <= \ch[7]~output_o\;
END structure;


