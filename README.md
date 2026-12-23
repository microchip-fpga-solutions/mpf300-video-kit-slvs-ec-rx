
# Microchip PolarFire® Scalable Low-Voltage Signaling with Embedded Clock Design

## Introduction

This repository contains a high-speed SLVS-EC video solution built on Microchip’s PolarFire® FPGA [Video Kit](https://www.microchip.com/en-us/development-tool/MPF300-VIDEO-KIT-NS). The demo runs with the Video Kit, an SLVS-EC FMC camera, and an HDMI monitor. Built using Microchip’s Libero® SoC Design Suite, it provides an integrated example of capturing, processing, and displaying video. 

Scalable Low-Voltage Signaling with Embedded Clock (SLVS-EC) is an advanced interface standard pioneered by Sony Semiconductor Solutions Corporation (SSS) for high-speed, high-definition image-sensor transmission. Its embedded clock makes it suitable for applications requiring greater capacity, higher speeds, or longer transmission distances. SLVS-EC expands Microchip’s [Smart Embedded Vision](https://www.microchip.com/en-us/solutions/industrial/smart-embedded-vision) IP portfolio for high-speed video applications in intelligent-edge devices. 
 
## Table of Contents

- [Introduction](#introduction)
- [Table of Contents](#table-of-contents)
- [Features](#features)
- [Design Architecture](#design-architecture)
- [Demo Requirements](#demo-requirements)
- [Demo Prerequisites](#demo-prerequisites)
- [Video Control GUI Installation](#video-control-gui-installation)
- [Setting Up the Demo](#setting-up-the-demo)
  - [Setting Up the Hardware](#setting-up-the-hardware)
- [Running the Demo](#running-the-demo)
- [Functional Description](#functional-description)
  - [Hardware Implementation](#hardware-implementation)
  - [I/O Ports](#io-ports)
  - [Clocking Structure](#clocking-structure)
  - [Reset Structure](#reset-structure)
- [Resource Utilization](#resource-utilization)
- [Appendix A: Running the Tcl Script](#appendix-a-running-the-tcl-script)
- [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express)
- [Appendix C: Troubleshooting Guide](#appendix-c-troubleshooting-guide)
- [Documentation and Support](#documentation-and-support)
- [Glossary](#glossary)

## Features

The supported features of the Scalable Low-Voltage Signaling with Embedded Clock Design are as follows:

  - Supports baud grades 1–4, with baud rates of 1,188, 2,376, 4,752, and 9,504 Mbps, respectively.
  - Supports RAW-8, RAW-10, RAW-12, and RAW-16 pixel formats.
  - Supports 2, 4, and 8-lane configurations.
  - Supports embedded packet decoding for 2, 4, and 8 lanes.
  - Supports 8b/10b encoding.
  - Uses the FPGA’s high-speed transceivers to recover the pixel clock and data from the image sensor’s serial stream.
  - Captures 4K video from an SLVS-EC FMC camera and outputs cropped 1080p60 video over HDMI 2.0 TX.
  - Processes raw video data through an Image Signal Processing (ISP) pipeline.
  - Provides GUI-based image parameter controls.
  - Supports auto-exposure control.

## Design Architecture

The following figure shows a high-level block diagram of the design.  

**Note:** The SLVS-EC demo design has been updated to use the PCS mode of the transceiver (XCVR) with integrated 8b/10b encoding and decoding, replacing the previous PMA mode with an external CORE_PCS module. Additionally, the design continuously monitors and corrects disparity errors from the XCVR.  

<p align="center">
  <img src="Images/block_diagram.png" alt="Block Diagram"><br>
  <strong>Figure 1. Block Diagram</strong>
</p>

The following steps outline the preceding block diagram: 
1. The IMX sensor transmits video data through the SLVS FMC daughter card to the transceiver (XCVR), which subsequently forwards the data to the SLVS-EC Rx IP. The system continuously monitors and corrects disparity errors from the XCVR. If a disparity error occurs for "DISPARITY_ERR_WIDTH" consecutive cycles, the sensor enters standby mode for "RST_CNT_CLKS" clock cycles before exiting reset and resuming normal operation. Both DISPARITY_ERR_WIDTH and RST_CNT_CLKS are configurable at compile time in the XCVR_DISPARITY_CORRECTION.v RTL module.  
2. The SLVS-EC Rx IP decodes the SLVS-EC format and generates RAW pixel output, which is stored in the DDR memory as a video frame (consisting of PolarFire ® DDR4, DDR Write, DDR Read, and DDR Arbiter).  
3. The Raw video frame is read back and processed through the video pipeline consisting of Bayer interpolation, Gamma correction, and Image enhancement.  
4. The processed video is streamed over HDMI output by using Display Controller and HDMI 2.0 Tx IP.  
5. This design also integrates a separate processing block, the PROC_SUB_SYSTEM, which is responsible for initializing the IMX-530 sensor camera through the I2C interface.  

## Demo Requirements 

The following table lists the hardware and software requirements for running the demo:

<div align="center">
<p><b>Table 1: Demo Requirements</b></p>

| Category | Requirement | Description |
|----------|-------------|-------------|
| Hardware | PolarFire® FPGA Video Kit| [MPF300-VIDEO-KIT-NS](https://www.microchip.com/en-us/development-tool/MPF300-VIDEO-KIT-NS): PolarFire Video and Imaging board with MPF300T-1FCG1152E Device |
| Hardware | SLVS-EC FMC| [VIDEO-DC-SLVS](https://www.microchip.com/en-us/development-tool/VIDEO-DC-SLVS) |
| Hardware | HDMI Cables | Connects the HDMI output to the sink and HDMI source data to the FPGA |
| Hardware | PC or Laptop (optional) | For UART monitoring and optional programming/debugging |
| Hardware | HDMI Monitor | 1920 x 1080, 60 Hz resolution monitor for the HDMI 2.0 transmitter (Tx) port |
| Software | FlashPro Express | [FlashPro Express](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/programming-and-debug/lab) used to program the supplied job file. |
| Software | Libero® SoC Design Suite | [Libero® SoC Design Suite](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions) used to open, modify, and rebuild the design. |
| Software | Video Control GUI | Adjusts video brightness, contrast, and color balance through a host PC|
| Software | Microchip FPGA_GUI_Pack | [Microchip FPGA_GUI_Pack](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/SOCDesignFiles/FPGA_GUI_Pack_Installer.zip) includes the run-time engine and drivers required to run the Video Control GUI |

</div>

## Demo Prerequisites

Before you start the demo, ensure that the following components are in place:

1. Download the packaged archive `mpf300-video-kit-slvs-ec-rx-vxxxx.x_job.zip` for this release from the release assets of [this](https://github.com/microchip-fpga-solutions/mpf300-video-kit-slvs-ec-rx/releases) repo. 
Extract it to obtain the programming .job file (`mpf300-video-kit-slvs-ec-rx.job`) used with FlashPro Express. See [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express).
2. To rebuild the design from scratch, use the Tcl scripts provided in the `hw/` folder of this repository. See [Appendix A: Running the Tcl Script](#appendix-a-running-the-tcl-script).
3. Download and install FlashPro Express to program the device from the [Lab Programming and Debug Tools](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/programming-and-debug/lab) webpage.
4. Download and install the Libero® SoC Design Suite from [Libero SoC Software Downloads](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions).
5. Download and Install the Video Control GUI. See [Video Control GUI Installation ](#video-control-gui-installation) 

> **Important:** The Libero SoC version and complete IP-core version list validated for each release are documented in the release notes on the [GitHub Releases](https://github.com/microchip-fpga-solutions/mpf300-video-kit-slvs-ec-rx/releases) page.

## Video Control GUI Installation 

To install the Video Control GUI, perform the following steps:
1. Download the packaged archive `mpf300-video-kit-slvs-ec-rx_vxxxx.x_gui.zip` for this release from the release assets of [this](https://github.com/microchip-fpga-solutions/mpf300-video-kit-slvs-ec-rx/releases) repo. 
1. Extract the contents of the `mpf300-video-kit-slvs-ec-rx-vxxxx.x_gui.zip` file.
2. To install the demo GUI, run the setup.exe file from `mpf300-video-kit-slvs-ec-rx-vxxxx.x_gui` with admin rights and follow the on-screen instructions.

The Video Control GUI is now ready for use.

> **Important:** At the end of the installation, you may be prompted to download and install the [FPGA_GUI_Pack](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/SOCDesignFiles/FPGA_GUI_Pack_Installer.zip), if it is not already available on your system. For any queries encountered while running the installer, contact [Microchip Technical Support](https://www.microchip.com/en-us/support).

## Setting Up the Demo 

Setting up the demo involves the following steps.

- Setting up the Hardware
- Programming the FPGA Device - see [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express)

### Setting Up the Hardware 

The following figure shows the PolarFire FPGA [Video Kit](https://www.microchip.com/en-us/development-tool/MPF300-VIDEO-KIT-NS) :

<p align="center">
  <img src="Images/hardware_setup.png" alt="Hardware Setup"><br>
  <strong>Figure 2. Hardware Setup </strong>
</p>

For setting up the hardware, perform the following steps:  
1. Connect the VIDEO-DC-SLVS to the **J14** FMC Connector on the PolarFire Video Kit.  
2. Connect the power supply cable to **J20** of the PolarFire Video Kit.  
3. Connect the host PC to the PolarFire Video Kit through **J12** using a USB mini cable.  
4. Connect the HDMI monitor to **J1** (HDMI 2.0 transmitter (Tx) port) of the PolarFire Video Kit.  
5. Power up the HDMI monitor.  
6. Power up the board using the **SW4** slide switch. 

#### Jumper and Switch Settings

The following table lists the jumper settings of PolarFire FPGA Video Kit: 

<div align="center">
<p><b>Table 2: Jumper and Switch Settings </b></p>

| Jumper | Default Position | Description |
| --- | --- | --- |
| J15 | Open | SPI Slave and Master mode selection By default, select SPI master |
| J17 | Open | 100K PD for TRSTn By default, 1K PD is connected |
| J19 | Pin 1 and 2 | Default: XCVR_VREF is connected to GND |
| J28 | Pin 1 and 2 | Default: Programming through the FTDI |
| J24/J6 | Pin 2 and 4 | J24 for Polarfire Video Kit REV 1 / J6 for Polarfire Video Kit REV 2. Default: VDDAUX4 voltage is set to 3.3V |
| J25 | Pin 1 and 2 | Set to 3.3V |
| J36 | Pin 1 and 2 | Default: Board power up through the SW4 |
| SW4 | OFF/ON | Power ON\OFF slide switch |
| SW6 | OFF | User slide switch Default position: OFF |
| J20 | 12 Volts Input | 12V input to the board |

</div>

Refer to the **Jumper Settings** section of the [UG0872: PolarFire MPF300T FPGA Video Kit User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/microsemi_polarfire_mpf300t_fpga_video_kit_user_guide_v1.pdf) to verify any additional jumper settings.

## Running the Demo 

"When the board is powered ON, the live video captured from the SLVS-EC camera is displayed on the HDMI monitor. The demo also allows configuring the Image signal processing settings through the UART GUI"

To use the demo GUI, perform the following steps:  

1. Start the **Video Control GUI** from the installation directory, see the following figure.  

<p align="center">
  <img src="Images/video_control_gui.png" alt="Video Control GUI"><br>
  <strong>Figure 3. Video Control GUI </strong>
</p>

2. In the **I/O** list, click the second largest COM port, and then click **Connect** .  

<p align="center">
  <img src="Images/com_connection.png" alt="Connecting the GUI and Video Kit"><br>
  <strong>Figure 4. Connecting the GUI and Video Kit </strong>
</p>

The following figure shows that the Connect button turns green indicating a successful connection.  

<p align="center">
  <img src="Images/connection_successful.png" alt="Connection Successful"><br>
  <strong>Figure 5. Connection Successful </strong>
</p>

3. Move the corresponding sliders appropriately to adjust the contrast and brightness and observe the change on the HDMI monitor.  

<p align="center">
  <img src="Images/adjust_contrast_brightness.png" alt="Adjusting Contrast and Brightness"><br>
  <strong>Figure 6.Adjusting Contrast and Brightness </strong>
</p>

4. Similarly, move the sliders to adjust the color balance of the image using the color balance sliders.  

<p align="center">
  <img src="Images/color_balance.png" alt="Color Balance "><br>
  <strong>Figure 7.Color Balance  </strong>
</p>

**Important: PIP Menu** , **Defective Pixel** , **Histogram** , and **Edge Detection** options are not supported in this demo.  

## Functional Description

### Hardware Implementation 

The following figure shows the Libero SoC implementation of the top-level SmartDesign. 

<p align="center">
  <img src="Images/high_level_slvs_ec_design.png" alt="High-Level SLVS-EC Design"><br>
  <strong>Figure 8. High-Level SLVS-EC Design</strong>
</p>

The SLVS-EC design includes the following key blocks:  
• HDMI_2P0_FHD_TX (HDMI_TX, PF_TX_PLL, and PF_XCVR_ERM)  
• Video_Pipelining_Block (IMX_TOP, DDR_Write, DDR_Read, DDR_AXI4_ARBITER, Display_Controller, Video_Processing_Block, intensity_average, and apb3_if)  
• IMX_TOP (SLVS_EC_RX, PF_XCVR_ERM, XCVR_DISPARITY_CORRECTION, PF_CCC, PF_XCVR_REF_CLK, CORERESET, and slvs_frame_end_gen)  
• Video_Processing_Block (Defective_Pixel, Bayer_Interpolation, CCM, ccm_io_flop, Gamma_Correction, and Image_Enhancement)  
• PF_DDR4  
• PROC_SS (MIV_RV32, CoreGPIO, PF_SRAM_AHBL_AXI, COREI2C, COREJTAGDEBUG, COREAXI4INTERCONNECT, COREAXITOAHBL, COREAHBTOAPB3, and CoreAPB3)  
• UART Interface (COREUART, addr_decoder, plot_mux, send_data, receive_data, and timer)  
• Clocks_and_Resets (PF_CCC, CORERESET_PF, and PF_INIT_MONITOR)  

#### XCVR Configuration -1 

The transceiver configuration for HDMI Tx implementation is shown in the following figure. The transceiver is configured in Tx only mode in 4 lane configuration. The clock signal is carried by LANE0, while lanes 1, 2, and 3 carry the blue, green, and red video signals. The transceiver is configured for Full High Definition (FHD) which is 1920 x 1080p at 60 frames per second. This configuration is labeled as XCVR Configuration -1, as shown in the following figure.

<p align="center">
  <img src="Images/xcvr_configuration_1.png" alt="XCVR Configuration -1 "><br>
  <strong>Figure 9. XCVR Configuration -1 </strong>
</p>

#### XCVR Configuration -2 

The XCVR is configured for Baud Grade 2 (2376 Mbps), while the SLVS-EC receiver operates in 8-lane mode and therefore requires eight transceiver lanes to receive the video data. In the PolarFire FPGA, transceiver lanes are grouped into quads of four. Accordingly, two quads are used to implement the 8-lane configuration, and both are configured as shown in the figure below.

<p align="center">
  <img src="Images/xcvr_configuration_2.png" alt="XCVR Configuration -2 "><br>
  <strong>Figure 10. XCVR Configuration -2 </strong>
</p>

**Note:** Enhanced Receiver Mode (ERM) is required for lane data rates of 4.7 Gbps and above, optional for lower speeds.  

##### XCVR Disparity Correction Module 

The XCVR_DISPARITY_CORRECTION module provides unified disparity error monitoring and ERM first-lock detection for XCVR configurations. A single instance of this module handles multiple lanes (2, 4, or 8).

The module includes the following capabilities:  

• Per-lane disparity error detection with configurable threshold (default: 16 consecutive errors)  
• CDC synchronization to common LANE0_RX_CLK_I domain  
• First-lock detection for ERM mode (parameter controlled)  
• Generates 32-cycle reset pulse and interrupt on error or first-lock event  

**Notes:** 
1. Set **ENABLE_ERM_FIRST_LOCK = 1** to enable ERM first-lock detection; set to 0 to disable.  
2. Set **NUM_LANES** parameter to match the design's lane configuration (2, 4, or 8).  

This module provides two output signals. RX_RST_CONTROL_O generates an active-low reset pulse to downstream logic when triggered, with a configurable duration (default: 32 cycles). RX_RST_CONTROL_INTERRUPT_O provides a single-cycle interrupt pulse to notify software of the event. It generates an interrupt under two conditions. On ERM first-lock, when all lanes are calibrated and valid, software should release the camera from GPIO reset. On disparity error, when 16 consecutive errors occur on any lane, software should reset the camera through I2C.  

**Unused Lane Tie-Off Requirements** : For configurations using fewer than eight lanes, unused lane inputs must be tied to appropriate values to ensure proper operation. The following table lists the required tie-off connections.  

<div align="center">
<p><b>Table 3: Unused Lane Input Tie-Off Values</b></p>


| Signal | Unused Lane Input Tie-Off Values |
| --- | --- |
| LANEx_RX_CLK_I | LANE0_RX_CLK_I |
| LANEx_RX_VALID_I | GND_net (1'b0) |
| LANEx_CALIBRATING_I | GND_net (1'b0) |
| LANEx_DISPARITY_ERR_I | 4'b0000 |

</div>

#### SLVS-EC Rx IP Configuration 

SLVS-EC Rx IP has the following configuration options: 

• DATA WIDTH has configuration options as Raw 8, Raw 10, Raw 12, and Raw 16
• LANE WIDTH has configuration options as two lanes, four lanes, and eight lanes  
• Video Interface has configuration options as Native and AXI4 Stream  

For more information about SLVS-EC Rx IP, see [PolarFire SLVS-EC Receiver IP user guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/polarfire_fpga_slvs_ec_user_guide.pdf).

The SLVS-EC Rx IP is configured with a native interface, which uses a Raw 8 configuration and a 8-lane width.  

<p align="center">
  <img src="Images/slvs_ec_rx_ip_configurator.png" alt="SLVS-EC Rx IP Configuration using Raw 8 and 8-Lane Width for Native Interface"><br>
  <strong>Figure 11. SLVS-EC Rx IP Configuration using Raw 8 and 8-Lane Width for Native Interface </strong>
</p>

#### HDMI TX IP Configuration 

HDMI Tx IP core is configured in Single bit mode for native interface. HDMI Tx IP encodes video, auxiliary, and control data to Transition-minimized Differential Signaling (TMDS) data, which pass through transceiver.

For more information about HDMI TX IP, see [HDMI TX IP User Guide](https://www.microchip.com/en-us/products/fpgas-and-plds/ip-core-tools/hdmi-tx)

<p align="center">
  <img src="Images/hdmi_tx_ip_configurator.png" alt="HDMI TX 2.0 IP Configuration using Single-bit Mode for Native Interface"><br>
  <strong>Figure 12. HDMI TX 2.0 IP Configuration using Single-bit Mode for Native Interface   </strong>
</p>

<a name="i-o-ports"></a>
### I/O Ports 

The following table lists the important I/O ports of the design.  

<div align="center">
<p><b>Table 4: Input and Output Ports</b></p>

| Port Name | Direction | Description |
| --- | --- | --- |
| LANE0_RXD_N | Input | Lane0 RX channel N |
| LANE0_RXD_P | Input | Lane0 RX channel P |
| LANE1_RXD_N | Input | Lane1 RX channel N |
| LANE1_RXD_P | Input | Lane1 RX channel P |
| LANE2_RXD_N | Input | Lane2 RX channel N |
| LANE2_RXD_P | Input | Lane2 RX channel P |
| LANE3_RXD_N | Input | Lane3 RX channel N |
| LANE3_RXD_P | Input | Lane3 RX channel P |
| LANE4_RXD_N | Input | Lane4 RX channel N |
| LANE4_RXD_P | Input | Lane4 RX channel P |
| LANE5_RXD_N | Input | Lane5 RX channel N |
| LANE5_RXD_P | Input | Lane5 RX channel P |
| LANE6_RXD_N | Input | Lane6 RX channel N |
| LANE6_RXD_P | Input | Lane6 RX channel P |
| LANE7_RXD_N | Input | Lane7 RX channel N |
| LANE7_RXD_P | Input | Lane7 RX channel P |
| LANE0_TXD_N | Output | Lane0 TX channel N |
| LANE0_TXD_P | Output | Lane0 TX channel P |
| LANE1_TXD_N | Output | Lane1 TX channel N |
| LANE1_TXD_P | Output | Lane1 TX channel P |
| LANE2_TXD_N | Output | Lane2 TX channel N |
| LANE2_TXD_P | Output | Lane2 TX channel P |
| LANE3_TXD_N | Output | Lane3 TX channel N |
| LANE3_TXD_P | Output | Lane3 TX channel P |
| REF_CLK_PAD_N | Input | Reference clock N |
| REF_CLK_PAD_P | Input | Reference clock P |
| CLK_IN | Input | 27 MHZ of CLK |
| RX | Input | RX for UART Interface |
| TCK | Input | JTAG Test Clock for Flash Pro Debug |
| TDI | Input | JTAG Test Data In for Flash Pro Debug |
| TMS | Input | JTAG Test Mode Select for Flash Pro Debug |
| TRSTB | Input | JTAG Test Reset for Flash Pro Debug |
| SLVS_EC_XCE | Output | Serial Communication Interface XCE Pin for i2c (Fixed to HIGH) |
| SLVS_EC_XMASTER | Output | Master/Slave Select (Slave Mode: HIGH, Master Mode: LOW) |
| SLVS_EC_RSTN | Output | SLVS Camera Reset |
| CLK_50MHZ | Input | 50 MHz of On Board Clock |
| TDO | Output | JTAG Test Data Out for Flash Pro Debug |
| SLVS_SCL | Input and Output | SLVS Cam I2C SCL |
| SLVS_SDA | Input and Output | SLVS Cam I2C SDA |
| GPIO_OUT_0[3:0] | Output | GPIO_OUT_0 is connected to LED0, 1, 2, 3. |
| TX | Output | Tx for UART Interface |

</div>

### Clocking Structure

The design uses the following on-board clocks:  
• The 27 MHz oscillator is used to provide a reference clock to PF_CCC_C0  
• The on-board 50 MHz clock, which is driven as DDR Reference Clock, Processor Sub System, and UART Interface  
• The XCVR TX PLL subsystem generates a bit clock and XCVR receives  
• The LANE0_RX_CLK_R XCVR Clock provides a reference clock to PF_CCC_C3 and generates 59.4 MHz  

The following figure shows the clocking structure of the design.  

<p align="center">
  <img src="Images/clocking_structure.png" alt="Clocking Structure "><br>
  <strong>Figure 13. Clocking Structure </strong>
</p>

### Reset Structure

The SLVS-EC design is initialized upon the de-assertion of the DEVICE_INIT_DONE signal from the PF_INIT_MONITOR block, along with the XCVR_INIT_DONE signal from the same block. In addition to this primary reset, the design incorporates three additional resets, each synchronized with a specific clock. The first reset, DDR_Write_reset, resets the DDR write operations and is synchronized with the clock from the SLVS-EC Rx IP. The second reset, Video processing reset, resets all the video processing IP and display controller IP, using the 148.5 MHz clock. The third reset, DDR_SYSTEM_reset, resets DDR read and arbiter operations, as well as other reset operations, utilizing the clock from the onboard 27 MHz source.  

The following figure shows the reset structure of the design.  

<p align="center">
  <img src="Images/reset_structure.png" alt="Reset Structure"><br>
  <strong>Figure 14. Reset Structure </strong>
</p>

## Resource Utilization

The following tables list the resource utilization of the Scalable Low-Voltage Signaling with Embedded Clock Design on the PolarFire® FPGA MPF300T-1FCG1152 device. These values might vary slightly for different Libero® runs, settings and seed values.

<div align="center">
<p><b>Table 5: Resource Utilization </b></p>

| Elements | Usage in Numbers |
|----------|------------------|
| Fabric 4LUTs | 43113 |
| Fabric DFFs | 34202 |
| Interface LUTs | 8220 |
| Interface DFFs | 8220 |
| Single-Ended I/Os | 78 |
| uSRAMs | 136 |
| LSRAMs | 180 |

</div>

## Appendix A: Running the Tcl Script 

Tcl scripts are provided in the [`hw/`](./hw/) folder to generate the Libero project for the PolarFire® Scalable Low-Voltage Signaling with Embedded Clock Design.

To run the Tcl flow, perform the following steps:

1. Launch the Libero® SoC software.
2. Click **Project** > **Execute Script**.
3. Browse to the [`hw/`](./hw/) folder in this repository and select `script.tcl`.
4. Click **Run**.

After successful execution, the Libero project is created inside the [`hw/`](./hw/) directory.

The full Tcl folder structure, per-file description, validated Libero version, and IP-core version list are documented in [`hw/README.md`](hw/README.md). For Tcl command syntax, see the [*Libero SoC Tcl Command Reference Guide*](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/libero/libero_soc_tcl_cmd_ref_ug_2026_1.pdf). For any queries about running the Tcl script, contact [Microchip Technical Support](https://www.microchip.com/support).

## Appendix B: Programming with FlashPro Express

1. Extract the programming .job file, `mpf300-video-kit-slvs-ec-rx.job` from the packaged archive `mpf300-video-kit-slvs-ec-rx-vxxxx.x_job.zip` which can be downloaded from the release assets of [this](https://github.com/microchip-fpga-solutions/mpf300-video-kit-slvs-ec-rx/releases) repo.
2. From the Windows Start menu, launch FlashPro Express.
5. To create a new job project, click **New** or navigate to the **Project** menu and select **New Job Project**.
6. In the Create **New Job Project** dialog box, configure the following:
   - Under Import FlashPro Express job file, click **Browse** and select the extracted ` .job` file.
   - Under FlashPro Express job project location, click **Browse** and select the desired location for saving the project.
7. Click OK. The required programming file will be loaded and selected for device programming.In the FlashPro Express window, verify that a programmer number is displayed in the Programmer field. If no programmer is detected, check the board connections and click **Refresh/Rescan Programmers**.
8. Click **Run** to start programming the device. After successful programming, the status **Run PASSED** is displayed.
9. Close FlashPro Express, or select **Exit** from the Project tab. The PolarFire device is now successfully programmed.
  
## Appendix C: Troubleshooting Guide

<div align="center">
<p><b>Table 6: Troubleshooting Guide</b></p>

| Issue | Possible Cause | Solution |
| --- | --- | --- |
| Programmer not detected | Board or USB connection issue | Check board connections and click **Refresh/Rescan Programmers** in FlashPro Express |
| No video after programming | Board was not power-cycled | Confirm **RUN PASSED**, then power-cycle the board using **SW4** |
| Camera not detected | SLVS-EC FMC card is disconnected | Check that VIDEO-DC-SLVS is connected to the **J14 FMC connector** |
| No LEDs turn on after power-up | Device not programmed, or firmware not loaded | Confirm **RUN PASSED** in FlashPro Express, check the `.job` file includes the firmware, then power-cycle the board using **SW4** |
| Only LED1 and LED2 turn on; LED3 stays off | Camera I2C setup is stuck because the camera does not respond | Check that VIDEO-DC-SLVS is firmly connected to the **J14 FMC connector**, check the jumper settings in Table 2, then power-cycle the board |
| LED1 blinks and LED2, LED3, LED4 stay on, but there is no video | SLVS-EC receiver has not locked, so camera streaming was never started | Check the camera and FMC connection and power-cycle the board. Check that `ENABLE_ERM_FIRST_LOCK = 1` in `XCVR_DISPARITY_CORRECTION` (it defaults to 1) |
| LED1 is not blinking | MIV_RV32 processor is stopped, or a debug session is running | Power-cycle the board. When using SoftConsole Debug Mode, remove the `.hex` file from the design, as noted under Debug Mode Notes |
| HDMI monitor shows no signal | • Incorrect connection or unsupported display mode<br>• Faulty or loose HDMI cable | • Connect the monitor to **J1** and use a **1920 × 1080, 60 Hz** monitor<br>• Replace it with a known-good High speed HDMI cable |
| HDMI display flickers or signal drops intermittently | Low quality or overly long HDMI cable | Use a known-good High speed HDMI cable |
| Video Control GUI will not connect | Wrong COM port selected | Select the second-largest COM port and click **Connect** |
| Image brightness or color is incorrect | Image settings need adjustment | Adjust the brightness, contrast, and color-balance sliders in the GUI |

</div>

### Debug Mode Notes

**Note**: Remove the `.hex` file from the design when you want to run the SoftConsole in Debug Mode.

## Documentation and support

- **Microchip FPGA Support:** Contact the Technical Support Center at [www.microchip.com/support](https://www.microchip.com/support). Mention the FPGA Device Part number, select an appropriate case category, and upload design files while creating a technical support case.
- **Customer Service (non-technical product support):** From North America, call 800.262.1060. From the rest of the world, call 650.318.4460. Fax, from anywhere in the world, 650.318.8044.
- **Reference Documents:**

  - [UG0872: PolarFire MPF300T FPGA Video Kit User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/microsemi_polarfire_mpf300t_fpga_video_kit_user_guide_v1.pdf)
  - [Libero SoC Tcl Command Reference Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/libero/libero_soc_tcl_cmd_ref_ug_2026_1.pdf)
  - [FlashPro Express User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/libero/flashpro_express_ug_2026_1.pdf)
  - [PolarFire SLVS-EC Receiver IP User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/polarfire_fpga_slvs_ec_user_guide.pdf)
  - [HDMI TX IP User Guide](https://www.microchip.com/en-us/products/fpgas-and-plds/ip-core-tools/hdmi-tx)

## Glossary

<div align="center">
<p><b>Table 7: Glossary of Terms</b></p>

| Term | Definition |
|------|------------|
| AXI4 | Advanced eXtensible Interface 4 — a high-performance on-chip communication protocol for connecting components |
| CDC | Clock Domain Crossing — the transfer of signals between circuits operating in different clock domains |
| DDR4 | Double Data Rate 4 — a memory technology that transfers data on both edges of the clock signal |
| FTDI | Future Technology Devices International — a company known for chips that provide USB connectivity and interface conversion |
| I2C | Inter-Integrated Circuit — a two-wire serial communication bus used to connect integrated circuits |
| IMX | Sony image sensor — a series of CMOS image sensors used in cameras and embedded vision systems |
| FMC | FPGA Mezzanine Card — standardized daughter-card connector used by the SLVS-EC FMC Daughter Card on the Video Kit |
| CCC | Clock Conditioning Circuit — Microchip FPGA primitive that generates and phase-aligns derived clocks from a reference. |
| FPGA | Field Programmable Gate Array |
| IP core | Reusable pre-verified logic block instantiated in the design |
| MIV | Mi-V — Microchip's RISC-V soft-processor implementation used as the design's control processor |
| PCS | Physical Coding Sublayer — the transceiver layer responsible for encoding/decoding, alignment, and scrambling |
| PLL | Phase-Locked Loop |
| PMA | Physical Medium Attachment — the analog transceiver layer |
| PROC_SS | Processor Subsystem — the MIV-based control block that manages IP configuration and link management |
| HDMI | High-Definition Multimedia Interface — a digital interface used to transmit video and audio from a source device to a display.
| TMDS | Transition-Minimized Differential Signaling — a signaling method used by HDMI to transmit video, audio, and control data over differential pairs
| SLVS | Scalable Low-Voltage Signaling — a high-speed differential interface commonly used to transmit image data from an image sensor or camera device |
| SLVS-EC | SLVS Embedded Clock — an SLVS interface variant in which clock information is embedded within the data stream, reducing the need for a separate clock lane |
| TX / RX | Transmit / Receive |
| XCVR | Transceiver — high-speed serial I/O block (PMA + PCS) |

</div