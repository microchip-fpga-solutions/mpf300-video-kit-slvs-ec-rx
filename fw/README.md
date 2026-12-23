# Firmware — PolarFire® Scalable Low-Voltage Signaling with Embedded Clock Design

This folder contains the SoftConsole firmware project that runs on the MIV_RV32 (Mi-V RISC-V®) soft processor inside the PolarFire® FPGA. The firmware performs the control-plane management for the Scalable Low-Voltage Signaling with Embedded Clock Design on the PolarFire Video Kit (MPF300T-1FCG1152E).

The firmware is not required for programming the device — the prebuilt `.hex` image is preloaded into the FPGA spi_flash inside the `.job` file distributed on the [GitHub Releases](https://github.com/microchip-fpga-solutions/mpf300-video-kit-slvs-ec-rx/releases) page. This folder is provided so the firmware can be rebuilt, modified, and re-debugged from source.

## Firmware Responsibilities

The firmware in the processor subsystem manages camera initialization and video-control functions for the SLVS-EC design:

- **Camera initialization and recovery:** Controls the IMX530 camera through I²C, including releasing camera reset after SLVS-EC receiver lanes achieve first lock and resetting the camera when a disparity-error event is reported.
- **Video controls:** Receives settings from the Video Control GUI and updates image parameters such as brightness, contrast, and color balance. The design also supports auto-exposure control.
- **Diagnostics and event handling:** Uses the UART interface for monitoring and handles XCVR disparity-correction interrupts, which report first-lock and disparity-error events.

## Validation Environment

| Tool | Version |
| --- | --- |
| SoftConsole | **2022.2** |
| Mi-V soft processor | MIV_RV32 v3.1.200 (base RV32I ISA) |
| Toolchain | GNU RISC-V Cross (bundled with SoftConsole 2022.2) |

## Directory Structure

```
fw/
 ├── .gitignore                              Excludes build artefacts and workspace metadata
 ├── .metadata
 ├── README.md                               Generic Mi-V soft-processor project notes
 └── miv-rv32i-slvs-ec-rx/                   Firmware project
     ├── .project / .cproject / .settings/   Eclipse/SoftConsole project files
     ├── miv32i-Debug/                       Prebuilt Debug output (.elf, .hex, .map, .lst)
     ├── miv32i-Release/                     Prebuilt Release build files
     └── src/
         ├── main.c                          Top-level control loop
         ├── application/                    Application modules
         │   ├── delay                       Delay helpers
         │   ├── slvs_ec_corei2c             SLVS-EC camera configuration over CoreI2C
         │   └── sincons_func                Supporting functions
         ├── boards/polarfire-video-kit/     Board-specific fpga_design_config
         └── Platforms/
             ├── drivers/                    IP drivers
             ├── hal/                        Hardware abstraction layer
             ├── miv_rv32_hal/               MIV_RV32 HAL
             └── README.md
```

## Prerequisites

Before building the firmware, ensure the following are in place:

1. **SoftConsole v2022.2** installed on the host PC. Download from the [SoftConsole webpage](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/soc-fpga/softconsole).
2. **Hardware programmed** with the `.job` file (see [Appendix B: Programming with FlashPro Express](../README.md#appendix-b-programming-with-flashpro-express) in the top-level README). Debugging the firmware requires the FPGA fabric to be up.
3. **USB cable** connected to the J12 port on the PolarFire Video Kit — this exposes both the FTDI UART interface used by the Video Control GUI and the JTAG interface used by SoftConsole for flashing and debugging.

## Building the Firmware

The `fw/` folder is a pre-configured SoftConsole workspace. To rebuild the firmware:

1. Launch **SoftConsole 2022.2**.
2. When prompted for a workspace, browse to `fw/` and click **Launch**. The `miv-rv32i-slvs-ec-rx` project appears in the **Project Explorer** automatically.
3. Select the build configuration:
   - Right-click the project > **Build Configurations** > **Set Active** > **miv32i-Debug** (or **miv32i-Release**).
4. Build the project:
   - Right-click the project > **Build Project**.

> **Alternative — fresh workspace:** To use an isolated SoftConsole workspace, launch SoftConsole and point at any empty folder. Then in the **Project Explorer**:
>   - **File** > **Import** > **General** > **Existing Projects into Workspace** > **Next**.
>   - Set the **root directory** to `fw/miv-rv32i-slvs-ec-rx/`.
>   - Select the `miv-rv32i-slvs-ec-rx` project and click **Finish**.

On a successful build, the output artefacts are produced under `miv32i-Debug/` (or `miv32i-Release/`):

| Artefacts | Purpose |
| --- | --- |
| `miv-rv32i-slvs-ec-rx.elf` | Executable used by the SoftConsole debugger |
| `miv-rv32i-slvs-ec-rx.hex` | Intel-hex image loaded into spi_flash by Libero |

## Running / Debugging the Firmware

There are two ways to run the firmware:

### Option 1: Run from spi_flash (production)

The prebuilt `.hex` is already embedded in the `.job` file distributed on the [GitHub Releases](https://github.com/microchip-fpga-solutions/mpf300-video-kit-slvs-ec-rx/releases) page. After programming the device with FlashPro Express, the firmware runs automatically from spi_flash at power-on. **LED1** blinking indicates the MIV processor is executing.

### Option 2: Debug from SoftConsole (development)

To run or debug modified firmware from SoftConsole:

1. Program the FPGA fabric with the `.job` file first (see the top-level README).
2. Connect the USB cable to J12 on the PolarFire Video Kit.
3. In SoftConsole, right-click the project and select **Debug As** > **Debug Configurations…**.
4. Under **GDB OpenOCD Debugging**, select the launch configuration provided in the project (`miv-rv32i-slvs-ec-rx miv32i-Debug.launch`).
5. Click **Debug**. SoftConsole downloads the ELF over JTAG, halts at `main`, and hands control to the debugger.

> **Note:** Remove the .hex file from the design when you want to run the firmware from SoftConsole in Debug mode.

### Updating the Firmware in spi_flash

To re-embed a rebuilt `.hex` into the `.job` file for FlashPro Express distribution:

1. In Libero SoC, open the design project (see [hw/README.md](../hw/README.md)).
2. Open **Configure Design Initialization Data and Memories** and point the spi_flash client at the rebuilt `.hex`.
3. Re-run **Generate FPGA Array Data** and **Generate FlashPro Data** to produce a new `.job` file.

### Video Control GUI Output

The firmware communicates with the Video Control GUI over the FTDI UART interface on J12. When the firmware is running correctly:

1. Start the **Video Control GUI**, select the board's COM port (the second largest COM port in the list), and click **Connect**. The Connect button turns green to indicate a successful connection.
2. The GUI controls — **Contrast**, **Brightness**, **Color Balance** and **Alpha**— update the video on the connected monitors.
3. The **Full HD** HDMI monitor displays the feed from the SLVS EC camera.

See [Using the Video Control GUI](../README.md#using-the-video-control-gui) in the top-level README for the full GUI procedure.

> **Note:** Only one application can open the COM port at a time. Close any serial terminal connected to the board before connecting the Video Control GUI.

## Support

For questions about the firmware or debugging, contact [Microchip Technical Support](https://www.microchip.com/support).