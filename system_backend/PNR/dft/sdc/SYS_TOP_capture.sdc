###################################################################

# Created by write_sdc on Sun Oct 5 04:50:09 2025

###################################################################
set sdc_version 2.0

set_units -time ns -resistance kOhm -capacitance pF -voltage V -current mA
set_operating_conditions -max scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -max_library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -min scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c -min_library scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c
set_driving_cell -lib_cell BUFX2M -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -pin Y [get_ports test_mode]
set_driving_cell -lib_cell BUFX2M -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -pin Y [get_ports SE]
set_driving_cell -lib_cell BUFX2M -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -pin Y [get_ports SI]
set_driving_cell -lib_cell BUFX2M -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -pin Y [get_ports UART_RX_IN]
set_load -pin_load 0.1 [get_ports SO]
set_load -pin_load 0.1 [get_ports UART_TX_O]
set_load -pin_load 0.1 [get_ports parity_error]
set_load -pin_load 0.1 [get_ports framing_error]
set_case_analysis 1 [get_ports test_mode]
create_clock [get_ports REF_CLK]  -period 10  -waveform {0 5}
set_clock_uncertainty -setup 0.2  [get_clocks REF_CLK]
set_clock_uncertainty -hold 0.1  [get_clocks REF_CLK]
set_clock_transition -min -fall 0.5 [get_clocks REF_CLK]
set_clock_transition -min -rise 0.5 [get_clocks REF_CLK]
set_clock_transition -max -fall 0.5 [get_clocks REF_CLK]
set_clock_transition -max -rise 0.5 [get_clocks REF_CLK]
create_clock [get_ports UART_CLK]  -period 271  -waveform {0 135}
set_clock_uncertainty -setup 0.2  [get_clocks UART_CLK]
set_clock_uncertainty -hold 0.1  [get_clocks UART_CLK]
set_clock_transition -min -fall 0.5 [get_clocks UART_CLK]
set_clock_transition -min -rise 0.5 [get_clocks UART_CLK]
set_clock_transition -max -fall 0.5 [get_clocks UART_CLK]
set_clock_transition -max -rise 0.5 [get_clocks UART_CLK]
create_generated_clock [get_pins clk_gating/GATED_CLK]  -name ALU_CLK  -source [get_ports REF_CLK]  -master_clock REF_CLK  -divide_by 1  -add
set_clock_uncertainty -setup 0.2  [get_clocks ALU_CLK]
set_clock_uncertainty -hold 0.1  [get_clocks ALU_CLK]
create_generated_clock [get_pins tx_clk_div/o_div_clk]  -name TX_CLK  -source [get_ports UART_CLK]  -master_clock UART_CLK  -divide_by 32  -add
set_clock_uncertainty -setup 0.2  [get_clocks TX_CLK]
set_clock_uncertainty -hold 0.1  [get_clocks TX_CLK]
create_generated_clock [get_pins rx_clk_div/o_div_clk]  -name RX_CLK  -source [get_ports UART_CLK]  -master_clock UART_CLK  -divide_by 1  -add
set_clock_uncertainty -setup 0.2  [get_clocks RX_CLK]
set_clock_uncertainty -hold 0.1  [get_clocks RX_CLK]
create_clock [get_ports scan_clk]  -name DFTCLK  -period 10  -waveform {0 5}
set_clock_uncertainty -setup 0.2  [get_clocks DFTCLK]
set_clock_uncertainty -hold 0.1  [get_clocks DFTCLK]
set_clock_transition -min -fall 0.05 [get_clocks DFTCLK]
set_clock_transition -min -rise 0.05 [get_clocks DFTCLK]
set_clock_transition -max -fall 0.05 [get_clocks DFTCLK]
set_clock_transition -max -rise 0.05 [get_clocks DFTCLK]
set_input_delay -clock RX_CLK  54.2  [get_ports UART_RX_IN]
set_input_delay -clock DFTCLK  2  [get_ports test_mode]
set_input_delay -clock DFTCLK  2  [get_ports SI]
set_input_delay -clock DFTCLK  2  [get_ports SE]
set_output_delay -clock RX_CLK  54.2  [get_ports parity_error]
set_output_delay -clock RX_CLK  54.2  [get_ports framing_error]
set_output_delay -clock TX_CLK  1734.4  [get_ports UART_TX_O]
set_output_delay -clock DFTCLK  2  [get_ports SO]
set_clock_groups -asynchronous -name REF_CLK_1 -group [list [get_clocks REF_CLK] [get_clocks ALU_CLK]] -group [list [get_clocks UART_CLK] [get_clocks RX_CLK] [get_clocks TX_CLK]]
set_clock_groups -asynchronous -name REF_CLK_2 -group [list [get_clocks REF_CLK] [get_clocks UART_CLK] [get_clocks ALU_CLK] [get_clocks TX_CLK] [get_clocks RX_CLK]] -group [get_clocks DFTCLK]

set_case_analysis 1 test_mode
set_case_analysis 0 SE
