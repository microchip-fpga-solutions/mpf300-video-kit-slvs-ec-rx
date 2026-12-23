###############################################################################################################################################
# © 2026 Microchip Technology Inc. and its subsidiaries
# All rights reserved.
# ANY USE OR REDISTRIBUTION IN PART OR IN WHOLE MUST BE HANDLED IN
# ACCORDANCE WITH THE MICROCHIP LICENSE AGREEMENT AND MUST BE APPROVED
# IN ADVANCE IN WRITING
##################################################################################################################################################
# Title        : script.tcl
# Description  : This is the top-level script, which creates the FPGA HW Project. 
#                It invokes all the below TCLs which are required to complete the FPGA design flow.
#         	      -- 1_create_design.tcl: Executes all the required core configuration TCLs with necessary user HDL files to generate the design.
#		              -- 2_constrain_design.tcl: Applies all the necessary constraints for the design.
#      		        -- 3_sim_flow.tcl : Imports the testbench, other required simulation files and simulates the design.
#		              -- 4_implement_design.tcl : Runs synthesis, place & route, and verify timing design flow steps.
#        	        -- 5_program_design.tcl : Creates and exports the programming job file.              
####################################################################################################################################################

# Call common.tcl which contains required cores with the versions numbers to run the TCL scripts
source ./common/common.tcl

# A common procedure to compute the runtime for each command run in Libero.
# Get tool name from the command
proc run_tool_wrapper { cmd } {
  regexp {run_tool\s+-name\s+\{*(\w*)\}*} $cmd full1 tool;
  puts "Starting $tool command";
  set full_cmd "time \{ $cmd \}";
  set TIME_start [clock seconds];
  set runtime [ eval $full_cmd ];
  set TIME_taken [expr [clock seconds] - $TIME_start];
  puts "\nRUNTIME:$tool=$TIME_taken secs\n";
  set runtime_secs [ expr [lindex $runtime 0]/1000000 ];
  puts "\nRUNTIME_bytime:$tool=$runtime_secs secs\n";
}

#tool profiles 
set synprofile1 {Synplify Pro ME}
set simuprofile1 {QuestaSim ME} 

# Device-specific Variables
set die_eval {MPF300T}
set eval_package {FCG1152}
set eval_part_range {EXT}

# Set Project name
set Prjname "mpf_slvs_ec_rx_v2026p1_df"

# Set Project Location
set PrjLocation "./$Prjname"

#variable used in the design
set SimTime 100us
set Effort_Level true 
set Multi_Pass_Layout false 
set Repair_Min_Delay true

# Remove existing project if present
file delete -force ${PrjLocation}

# Proceed with creating the new project
new_project \
	-name "$Prjname" \
	-location "$PrjLocation" \
	-family "PolarFire" \
	-die $die_eval \
	-package $eval_package \
	-die_voltage "1.05" \
	-speed "-1" \
	-part_range $eval_part_range \
	-hdl "VERILOG"
smartdesign -memory_map_drc_change_error_to_warning 1 -bus_interface_data_width_drc_change_error_to_warning 1 -bus_interface_id_width_drc_change_error_to_warning 1

# Set VHDL language version for this project
select_profile -name $synprofile1
select_profile -name $simuprofile1

puts "Project created successfully"

# Core Downloads
download_core -vlnv "Microchip:SolutionCore:Bayer_Interpolation:$Bayer_Interpolationver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:COREAHBTOAPB3:$COREAHBTOAPB3ver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:CoreAPB3:$CoreAPB3ver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:COREAXI4INTERCONNECT:$COREAXI4INTERCONNECTver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:COREAXITOAHBL:$COREAXITOAHBLver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:CoreGPIO:$CoreGPIOver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:COREI2C:$COREI2Cver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:COREJTAGDEBUG:$COREJTAGDEBUGver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:CORERESET_PF:$CORERESET_PFver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:DirectCore:COREUART:$COREUARTver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microchip:SolutionCore:DDR_AXI4_ARBITER_PF:$DDR_AXI4_ARBITER_PFver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microchip:SolutionCore:DDR_Read:$DDR_Readver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microchip:SolutionCore:DDR_Write:$DDR_Writever" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microchip:SolutionCore:Display_Controller:$Display_Controllerver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microsemi:SolutionCore:Gamma_Correction:$Gamma_Correctionver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microsemi:SolutionCore:Defective_Pixel:$Defective_Pixelver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microchip:SolutionCore:HDMI_TX:$HDMI_TXver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microchip:SolutionCore:Image_Enhancement:$Image_Enhancementver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Microsemi:MiV:MIV_RV32:$MIV_RV32ver" -location {www.microchip-ip.com/repositories/DirectCore}
download_core -vlnv "Actel:SgCore:PF_CCC:$PF_CCCver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SgCore:PF_CLK_DIV:$PF_CLK_DIVver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SystemBuilder:PF_DDR4:$PF_DDR4ver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SgCore:PF_INIT_MONITOR:$PF_INIT_MONITORver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SgCore:PF_OSC:$PF_OSCver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SystemBuilder:PF_SRAM_AHBL_AXI:$PF_SRAM_AHBL_AXIver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SgCore:PF_TX_PLL:$PF_TX_PLLver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SystemBuilder:PF_XCVR_ERM:$PF_XCVR_ERMver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Actel:SgCore:PF_XCVR_REF_CLK:$PF_XCVR_REF_CLKver" -location {www.microchip-ip.com/repositories/SgCore}
download_core -vlnv "Microchip:SolutionCore:SLVS_EC_RX:$SLVS_EC_RXver" -location {www.microchip-ip.com/repositories/DirectCore}

# Create design
source ./src/1_create_design.tcl

# Constrain design
source ./src/2_constrain_design.tcl

# Implement design
source ./src/4_implement_design.tcl

# Program design
source ./src/5_program_design.tcl

# Close project
close_project -save 1 
