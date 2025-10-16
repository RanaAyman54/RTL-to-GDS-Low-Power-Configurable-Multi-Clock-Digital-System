
####################################################################################
# Constraints
# ----------------------------------------------------------------------------
#
# 0. Design Compiler variables
#
# 1. Master Clock Definitions
#
# 2. Generated Clock Definitions
#
# 3. Clock Uncertainties
#
# 4. Clock Latencies 
#
# 5. Clock Relationships
#
# 6. #set input/output delay on ports
#
# 7. Driving cells
#
# 8. Output load


####################################################################################
           #########################################################
                  #### Section 0 : DC Variables ####
           #########################################################
set REF_CLK_PERIOD 10
set UART_CLK_PERIOD 271
set setup_skew 0.2
set hold_skew 0.1
set clk_transition 0.5
set TX_CLK_PERIOD [expr $UART_CLK_PERIOD*32]

#################################################################################### 

# Prevent assign statements in the generated netlist (must be applied before compile command)
set_fix_multiple_port_nets -all -buffer_constants -feedthroughs

####################################################################################
           #########################################################
                  #### Section 1 : Clock Definition ####
           #########################################################
#################################################################################### 
# 1. Master Clock Definitions 
# 2. Generated Clock Definitions
# 3. Clock Latencies
# 4. Clock Uncertainties
# 4. Clock Transitions
####################################################################################

#1. Master Clocks
create_clock -name REF_CLK -period $REF_CLK_PERIOD -waveform "0 [expr $REF_CLK_PERIOD/2]" [get_ports REF_CLK]
create_clock -name UART_CLK -period $UART_CLK_PERIOD -waveform "0 [expr $UART_CLK_PERIOD/2]" [get_ports UART_CLK]

set_clock_uncertainty -setup $setup_skew [get_clock REF_CLK ]
set_clock_uncertainty -hold $hold_skew [get_clock REF_CLK ]
set_clock_uncertainty -setup $setup_skew [get_clock  UART_CLK]
set_clock_uncertainty -hold $hold_skew [get_clock  UART_CLK]

set_clock_transition $clk_transition [get_clock REF_CLK  ]
set_clock_transition $clk_transition [get_clock  UART_CLK ]

#2. Generated clocks
create_generated_clock -master_clock REF_CLK -source [get_ports REF_CLK] \
                       -name "ALU_CLK" [get_port clk_gating/GATED_CLK] \
                       -divide_by 1
                     
create_generated_clock -master_clock UART_CLK -source [get_ports UART_CLK] \
                       -name "TX_CLK" [get_port tx_clk_div/o_div_clk] \
                       -divide_by 32

create_generated_clock -master_clock UART_CLK -source [get_ports UART_CLK] \
                       -name "RX_CLK" [get_port rx_clk_div/o_div_clk] \
                       -divide_by 1

set_clock_uncertainty -setup $setup_skew [get_clocks {ALU_CLK TX_CLK RX_CLK}]
set_clock_uncertainty -hold $hold_skew [get_clocks {ALU_CLK TX_CLK RX_CLK}]

set_dont_touch_network [get_clocks {REF_CLK UART_CLK ALU_CLK TX_CLK RX_CLK}]

#################################### SCAN Clocks ###################################

set DFT_CLK_NAME DFTCLK
set DFT_CLK_PER 10
set DFT_CLK_SETUP_SKEW 0.2
set DFT_CLK_HOLD_SKEW 0.1
set DFT_CLK_TRANSITION 0.05


create_clock -name $DFT_CLK_NAME -period $DFT_CLK_PER -waveform "0 [expr $DFT_CLK_PER/2]" [get_ports scan_clk]
set_clock_uncertainty -setup $DFT_CLK_SETUP_SKEW [get_clocks $DFT_CLK_NAME]
set_clock_uncertainty -hold $DFT_CLK_HOLD_SKEW  [get_clocks $DFT_CLK_NAME]
set_clock_transition  $DFT_CLK_TRANSITION [get_clocks $DFT_CLK_NAME]


set_dont_touch_network [get_clocks $DFT_CLK_NAME]


####################################################################################
           #########################################################
             #### Section 2 : Clocks Relationship ####
           #########################################################
####################################################################################
set_clock_groups -asynchronous -group [get_clocks {REF_CLK ALU_CLK}] -group [get_clocks {UART_CLK RX_CLK TX_CLK}]

set_clock_groups -asynchronous -group [get_clocks {REF_CLK UART_CLK ALU_CLK TX_CLK RX_CLK}]     \
                               -group [get_clocks $DFT_CLK_NAME]

####################################################################################
           #########################################################
             #### Section 3 : set input/output delay on ports ####
           #########################################################
####################################################################################
set in_delay_1 [expr 0.2*$UART_CLK_PERIOD]

set out_delay_1 [expr 0.2*$UART_CLK_PERIOD]
set out_delay_2 [expr 0.2*$TX_CLK_PERIOD]

set in2_delay  [expr 0.2*$DFT_CLK_PER]
set out2_delay [expr 0.2*$DFT_CLK_PER]

#Constrain  Input Paths
set_input_delay $in_delay_1 -clock RX_CLK [get_port UART_RX_IN ]

#Constrain  Output Paths
set_output_delay $out_delay_1 -clock RX_CLK [get_ports {parity_error framing_error}]
set_output_delay $out_delay_2 -clock TX_CLK [get_ports UART_TX_O]

#Constrain Scan Input Paths
set_input_delay $in2_delay -clock $DFT_CLK_NAME [get_ports {test_mode SI SE}]

#Constrain Scan Output Paths
set_output_delay $out2_delay -clock $DFT_CLK_NAME [get_port SO]

####################################################################################
           #########################################################
                  #### Section 4 : Driving cells ####
           #########################################################
####################################################################################
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port UART_RX_IN]

#scan ports
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_ports {test_mode SI SE}]

####################################################################################
           #########################################################
                  #### Section 5 : Output load ####
           #########################################################
####################################################################################
set_load 0.1 [get_ports {UART_TX_O parity_error framing_error}]

#scan ports
set_load 0.1  [get_port SO]
####################################################################################
           #########################################################
                 #### Section 6 : Operating Condition ####
           #########################################################
####################################################################################

# Define the Worst Library for Max(#setup) analysis
# Define the Best Library for Min(hold) analysis

set_operating_conditions -min_library "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -min "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -max_library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" -max "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c"

####################################################################################
           #########################################################
                  #### Section 8 : Case Analysis ####
           #########################################################
####################################################################################

set_case_analysis 1 [get_port test_mode]

