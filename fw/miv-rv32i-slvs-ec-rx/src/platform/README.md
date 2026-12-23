# Mi-V soft processor platform source code

## Repo organization

```
<platform>
  |
  |-- drivers
  |     |- fpga_ip
  |     |     | Core10GBaseKR_PHY
  |     |     | CoreGPIO
  |     |     | CoreI2C
  |     |     | CoreSPI
  |     |     | CoreSysServices_PF
  |     |     | CoreUARTapb
  |     |     | miv_plic              
  |     |     | miv_timer
  |     |     | miv_udma
  |     |     | miv_watchdog  
  |     |
  |     |- off_chip
  |     |     | spi_flash  
  |     |     |  .
  |     |
  |-- hal
  |     |
  |-- miv_rv32_hal
  |-- README.md

  
```

The drivers published here are compatible with the improved SoftConsole project folder structure being used in the latest [example projects](https://github.com/Mi-V-Soft-RISC-V/miv-rv32-bare-metal-examples).
These drivers can also be used with the legacy folder structure (projects released via Firmware Catalog) by defining the **LEGACY_DIR_STRUCTURE** macro in the SoftConsole project settings.

