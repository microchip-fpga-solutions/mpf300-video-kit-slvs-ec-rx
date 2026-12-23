file copy -force "./src/softconsole/miv-rv32i-slvs-ec-rx.hex" "./$Prjname/miv-rv32i-slvs-ec-rx.hex"

#Importing and Linking all the HDL source files used in the design
import_files -library {work} -hdl_source {./src/hdl/gen.v}
import_files -library {work} -hdl_source {./src/hdl/video_crop_filter.v}
import_files -library {work} -hdl_source {./src/hdl/XCVR_DISPARITY_CORRECTION.v}
import_files -library {work} -hdl_source {./src/hdl/addr_decoder.vhd}
import_files -library {work} -hdl_source {./src/hdl/apb_wrapper.vhd}
import_files -library {work} -hdl_source {./src/hdl/plot_mux.vhd}
import_files -library {work} -hdl_source {./src/hdl/receive_data.vhd}
import_files -library {work} -hdl_source {./src/hdl/send_data.vhd}
import_files -library {work} -hdl_source {./src/hdl/timer.vhd}

#Sourcing the Tcl files for creating individual components under the top level
source ./src/components/Bayer_Interpolation_C0.tcl
source ./src/components/COREAHBTOAPB3_C0.tcl
source ./src/components/CoreAPB3_C0.tcl
source ./src/components/COREAXI4INTERCONNECT_C0.tcl
source ./src/components/COREAXITOAHBL_C0.tcl
source ./src/components/CoreGPIO_C0.tcl
source ./src/components/COREI2C_C0.tcl
source ./src/components/COREJTAGDEBUG_C0.tcl
source ./src/components/CORERESET_PF_C0.tcl
source ./src/components/CORERESET_PF_C1.tcl
source ./src/components/CORERESET_PF_C2.tcl
source ./src/components/CORERESET_PF_C3.tcl
source ./src/components/COREUART_C0.tcl
source ./src/components/DDR_AXI4_ARBITER_PF_C0.tcl
source ./src/components/DDR_Read_C0.tcl
source ./src/components/DDR_Write_C0.tcl
source ./src/components/Defective_Pixel_C0.tcl
source ./src/components/Display_Controller_C0.tcl
source ./src/components/Gamma_Correction_C0.tcl
source ./src/components/HDMI_TX_C0.tcl
source ./src/components/Image_Enhancement_C0.tcl
source ./src/components/MIV_RV32_C0.tcl
source ./src/components/PF_CCC_C0.tcl
source ./src/components/PF_CCC_C1.tcl
source ./src/components/PF_CCC_C2.tcl
source ./src/components/PF_CCC_C3.tcl
source ./src/components/PF_CLK_DIV_C0.tcl
source ./src/components/PF_DDR4_C0.tcl
source ./src/components/PF_INIT_MONITOR_C0.tcl
source ./src/components/PF_OSC_C0.tcl
source ./src/components/PF_SRAM_AHBL_AXI_C0.tcl
source ./src/components/PF_TX_PLL_C0.tcl
source ./src/components/PF_XCVR_ERM_C0.tcl
source ./src/components/PF_XCVR_ERM_C1.tcl
source ./src/components/PF_XCVR_ERM_C2.tcl
source ./src/components/PF_XCVR_REF_CLK_C0.tcl
source ./src/components/SLVS_EC_RX_C0.tcl
 build_design_hierarchy
source ./src/components/apb3_if.tcl
source ./src/components/Clocks_and_Resets.tcl
 build_design_hierarchy
source ./src/components/HDMI_2P0_FHD_TX.tcl
 build_design_hierarchy
source ./src/components/IMX_TOP.tcl
 build_design_hierarchy
source ./src/components/PROC_SS.tcl
 build_design_hierarchy
source ./src/components/UART_interface.tcl
 build_design_hierarchy
source ./src/components/Video_Processing_Block.tcl
 build_design_hierarchy
source ./src/components/Video_Pipelining_Block.tcl
 build_design_hierarchy
source ./src/components/top.tcl
 build_design_hierarchy
set_root -module {top::work} 
save_project
puts "Design generated successfully
"
