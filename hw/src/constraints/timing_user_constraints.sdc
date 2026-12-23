#Constrain TCK
create_clock -name {TCK} -period 33.33 [ get_ports { TCK } ]
create_clock -name {CLK_IN} -period 37.037 [ get_ports { CLK_IN } ]

## SET ASYNCHRONOUS CLOCK GROUPS
#27MHZ On-board CLK_IN is an independent clock domain and does not have any CDC path
set_clock_groups -name {clk_grp_clk_in} -asynchronous -group [ get_clocks {CLK_IN } ]
set_clock_groups -name {clk_grp_clk_in_50mhz} -asynchronous -group [ get_clocks {CLK_50MHZ } ]

#IMX
set_clock_groups -name {clk_grpimx1_ccc} -asynchronous -group [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_CCC_C2_0/PF_CCC_C2_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grpimx_ccc} -asynchronous -group [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_CCC_C3_0/PF_CCC_C3_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_lane0} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C2_0/I_XCVR/LANE0/RX_CLK_R  } ]
set_clock_groups -name {clk_grp_lane1} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C2_0/I_XCVR/LANE1/RX_CLK_R  } ]
set_clock_groups -name {clk_grp_lane2} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C2_0/I_XCVR/LANE2/RX_CLK_R  } ]
set_clock_groups -name {clk_grp_lane3} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C2_0/I_XCVR/LANE3/RX_CLK_R  } ]
set_clock_groups -name {xcvr_imx} -asynchronous -group [ get_clocks {Video_Pipelining_Block_0/IMX_TOP_0/PF_CLK_DIV_C0_0/PF_CLK_DIV_C0_0/I_CD/Y_DIV} ]

set_clock_groups -name {clk_grp_lane4} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C1_0/I_XCVR/LANE0/RX_CLK_R  } ]
set_clock_groups -name {clk_grp_lane5} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C1_0/I_XCVR/LANE1/RX_CLK_R  } ]
set_clock_groups -name {clk_grp_lane6} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C1_0/I_XCVR/LANE2/RX_CLK_R  } ]
set_clock_groups -name {clk_grp_lane7} -asynchronous -group  [ get_clocks { Video_Pipelining_Block_0/IMX_TOP_0/PF_XCVR_ERM_C1_0/I_XCVR/LANE3/RX_CLK_R  } ]

##CCC
set_clock_groups -name {clk_grp_cam_ccc_c0o0} -asynchronous -group [ get_clocks { Clocks_and_Resets_0/PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_cam_ccc_c1o0} -asynchronous -group [ get_clocks { Clocks_and_Resets_0/PF_CCC_C1_0/PF_CCC_C1_0/pll_inst_0/OUT0 } ]


##DDR
set_clock_groups -name {clk_grp_cam_ddr_o1} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT1 } ]
set_clock_groups -name {clk_grp_cam_ddr_o2} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT2 } ]
set_clock_groups -name {clk_grp_cam_ddr_o0} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_cam_ddr_o3} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT3 } ]

##HDMI 2p0
set_clock_groups -name {clk_grp_hdmi_2p0_lane0} -asynchronous -group [ get_clocks { HDMI_2P0_FHD_TX_0/PF_XCVR_ERM_C0_0/I_XCVR/LANE0/TX_CLK_R } ]
set_clock_groups -name {clk_grp_hdmi_2p0_lane1} -asynchronous -group [ get_clocks { HDMI_2P0_FHD_TX_0/PF_XCVR_ERM_C0_0/I_XCVR/LANE1/TX_CLK_R } ]
set_clock_groups -name {clk_grp_hdmi_2p0_lane2} -asynchronous -group [ get_clocks { HDMI_2P0_FHD_TX_0/PF_XCVR_ERM_C0_0/I_XCVR/LANE2/TX_CLK_R } ]
set_clock_groups -name {clk_grp_hdmi_2p0_lane3} -asynchronous -group [ get_clocks { HDMI_2P0_FHD_TX_0/PF_XCVR_ERM_C0_0/I_XCVR/LANE3/TX_CLK_R } ]



set_clock_groups -name {clk_grp_jtag_tck} -asynchronous -group [ get_clocks { TCK } ]

set_clock_uncertainty -setup 0.15 [ get_clocks {Video_Pipelining_Block_0/IMX_TOP_0/PF_CCC_C3_0/PF_CCC_C3_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty -setup 0.15 [ get_clocks {Clocks_and_Resets_0/PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty -setup 0.15 [ get_clocks {Clocks_and_Resets_0/PF_CCC_C1_0/PF_CCC_C1_0/pll_inst_0/OUT0 } ]


set_input_delay -max 2 -clock {CLK_IN} [ get_ports { HDMI_SCL HDMI_SDA RX CAM1_SCL CAM1_SDA CAM2_SCL CAM2_SDA }]
set_input_delay -min 1 -clock {CLK_IN} [ get_ports { HDMI_SCL HDMI_SDA RX CAM1_SCL CAM1_SDA CAM2_SCL CAM2_SDA }]

set_output_delay -max 2 -clock {CLK_IN} [ get_ports {TX CAMERA_CLK CAM1_RST CAM1_SCL CAM1_SDA CAM2_RST CAM2_SCL CAM2_SDA CAM_CLK_EN GPIO_OUT_0[0] GPIO_OUT_0[1] GPIO_OUT_0[2] GPIO_OUT_0[3] HDMI_SCL HDMI_SDA } ]
set_output_delay -min 1 -clock {CLK_IN} [ get_ports {TX CAMERA_CLK CAM1_RST CAM1_SCL CAM1_SDA CAM2_RST CAM2_SCL CAM2_SDA CAM_CLK_EN GPIO_OUT_0[0] GPIO_OUT_0[1] GPIO_OUT_0[2] GPIO_OUT_0[3] HDMI_SCL HDMI_SDA } ]

