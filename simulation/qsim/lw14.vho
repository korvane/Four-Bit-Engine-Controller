-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Lite Edition"

-- DATE "12/03/2025 10:50:26"

-- 
-- Device: Altera 10M50DAF484C7G Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	engine IS
    PORT (
	clk : IN std_logic;
	rst : IN std_logic;
	y3 : OUT std_logic;
	y2 : OUT std_logic;
	y1 : OUT std_logic;
	y0 : OUT std_logic
	);
END engine;

ARCHITECTURE structure OF engine IS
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
SIGNAL ww_rst : std_logic;
SIGNAL ww_y3 : std_logic;
SIGNAL ww_y2 : std_logic;
SIGNAL ww_y1 : std_logic;
SIGNAL ww_y0 : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \Q[0]~5_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \Q[0]~6\ : std_logic;
SIGNAL \Q[1]~7_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \Q[1]~8\ : std_logic;
SIGNAL \Q[2]~9_combout\ : std_logic;
SIGNAL \Q[2]~10\ : std_logic;
SIGNAL \Q[3]~11_combout\ : std_logic;
SIGNAL \Q[3]~12\ : std_logic;
SIGNAL \Q[4]~13_combout\ : std_logic;
SIGNAL \YBUS~0_combout\ : std_logic;
SIGNAL \YBUS~1_combout\ : std_logic;
SIGNAL \YBUS~2_combout\ : std_logic;
SIGNAL \YBUS~3_combout\ : std_logic;
SIGNAL \YBUS~4_combout\ : std_logic;
SIGNAL \YBUS~5_combout\ : std_logic;
SIGNAL \YBUS~6_combout\ : std_logic;
SIGNAL \YBUS~7_combout\ : std_logic;
SIGNAL Q : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_YBUS~3_combout\ : std_logic;
SIGNAL \ALT_INV_YBUS~1_combout\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst <= rst;
y3 <= ww_y3;
y2 <= ww_y2;
y1 <= ww_y1;
y0 <= ww_y0;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_YBUS~3_combout\ <= NOT \YBUS~3_combout\;
\ALT_INV_YBUS~1_combout\ <= NOT \YBUS~1_combout\;

\y3~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_YBUS~1_combout\,
	devoe => ww_devoe,
	o => ww_y3);

\y2~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_YBUS~3_combout\,
	devoe => ww_devoe,
	o => ww_y2);

\y1~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \YBUS~5_combout\,
	devoe => ww_devoe,
	o => ww_y1);

\y0~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \YBUS~7_combout\,
	devoe => ww_devoe,
	o => ww_y0);

\clk~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

\Q[0]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Q[0]~5_combout\ = Q(0) $ (VCC)
-- \Q[0]~6\ = CARRY(Q(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(0),
	datad => VCC,
	combout => \Q[0]~5_combout\,
	cout => \Q[0]~6\);

\rst~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

\LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = (Q(4) & ((Q(2)) # (Q(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => Q(2),
	datac => Q(3),
	datad => Q(4),
	combout => \LessThan0~0_combout\);

\Q[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \Q[0]~5_combout\,
	asdata => VCC,
	clrn => \rst~input_o\,
	sload => \LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Q(0));

\Q[1]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Q[1]~7_combout\ = (Q(1) & (!\Q[0]~6\)) # (!Q(1) & ((\Q[0]~6\) # (GND)))
-- \Q[1]~8\ = CARRY((!\Q[0]~6\) # (!Q(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => Q(1),
	datad => VCC,
	cin => \Q[0]~6\,
	combout => \Q[1]~7_combout\,
	cout => \Q[1]~8\);

\~GND\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~GND~combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~GND~combout\);

\Q[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \Q[1]~7_combout\,
	asdata => \~GND~combout\,
	clrn => \rst~input_o\,
	sload => \LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Q(1));

\Q[2]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Q[2]~9_combout\ = (Q(2) & (\Q[1]~8\ $ (GND))) # (!Q(2) & (!\Q[1]~8\ & VCC))
-- \Q[2]~10\ = CARRY((Q(2) & !\Q[1]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => Q(2),
	datad => VCC,
	cin => \Q[1]~8\,
	combout => \Q[2]~9_combout\,
	cout => \Q[2]~10\);

\Q[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \Q[2]~9_combout\,
	asdata => \~GND~combout\,
	clrn => \rst~input_o\,
	sload => \LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Q(2));

\Q[3]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Q[3]~11_combout\ = (Q(3) & (!\Q[2]~10\)) # (!Q(3) & ((\Q[2]~10\) # (GND)))
-- \Q[3]~12\ = CARRY((!\Q[2]~10\) # (!Q(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => Q(3),
	datad => VCC,
	cin => \Q[2]~10\,
	combout => \Q[3]~11_combout\,
	cout => \Q[3]~12\);

\Q[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \Q[3]~11_combout\,
	asdata => \~GND~combout\,
	clrn => \rst~input_o\,
	sload => \LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Q(3));

\Q[4]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Q[4]~13_combout\ = Q(4) $ (!\Q[3]~12\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => Q(4),
	cin => \Q[3]~12\,
	combout => \Q[4]~13_combout\);

\Q[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \Q[4]~13_combout\,
	asdata => \~GND~combout\,
	clrn => \rst~input_o\,
	sload => \LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Q(4));

\YBUS~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~0_combout\ = (Q(3)) # ((Q(2) & (Q(1))) # (!Q(2) & (!Q(1) & !Q(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(3),
	datab => Q(2),
	datac => Q(1),
	datad => Q(0),
	combout => \YBUS~0_combout\);

\YBUS~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~1_combout\ = (Q(4)) # (\YBUS~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(4),
	datab => \YBUS~0_combout\,
	combout => \YBUS~1_combout\);

\YBUS~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~2_combout\ = (Q(3) & ((Q(2)) # ((Q(0) & Q(1))))) # (!Q(3) & (((!Q(1)) # (!Q(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(3),
	datab => Q(0),
	datac => Q(2),
	datad => Q(1),
	combout => \YBUS~2_combout\);

\YBUS~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~3_combout\ = (Q(4)) # ((\YBUS~2_combout\) # (!\YBUS~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(4),
	datab => \YBUS~2_combout\,
	datad => \YBUS~0_combout\,
	combout => \YBUS~3_combout\);

\YBUS~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~4_combout\ = (Q(3) & ((Q(2)) # ((Q(0) & Q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(3),
	datab => Q(2),
	datac => Q(0),
	datad => Q(1),
	combout => \YBUS~4_combout\);

\YBUS~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~5_combout\ = (\YBUS~4_combout\ & !Q(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \YBUS~4_combout\,
	datad => Q(4),
	combout => \YBUS~5_combout\);

\YBUS~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~6_combout\ = (!Q(3) & (((!Q(0) & !Q(1))) # (!Q(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(0),
	datab => Q(1),
	datac => Q(2),
	datad => Q(3),
	combout => \YBUS~6_combout\);

\YBUS~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \YBUS~7_combout\ = (Q(4) & \YBUS~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Q(4),
	datab => \YBUS~6_combout\,
	combout => \YBUS~7_combout\);
END structure;


