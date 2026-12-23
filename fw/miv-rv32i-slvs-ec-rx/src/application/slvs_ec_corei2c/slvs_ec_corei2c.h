/*---------------------------------------------------------------------------------------------------------------------------
-- File Name       : slvs_ec_corei2c.h
-- Description     : Declares SLVS-EC camera control interfaces and defines camera reset, clock-enable GPIOs, and I2C addresses.
-- © [2026] Microchip Technology Inc. and its subsidiaries
-- Subject to your compliance with the terms and conditions of the license agreement accompanying
-- this software, you may use this Microchip software and any derivatives exclusively with Microchip products.
-- You are responsible for complying with third party license terms applicable to your use of
-- third party software (including open source software) that may accompany this Microchip software.
-- SOFTWARE IS “AS IS.” NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE,
-- INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE.
-- IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE,
-- COST OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS BEEN ADVISED
-- OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL LIABILITY
-- ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS
-- SOFTWARE.
--***************************************************************************************************************************/

#ifndef APPLICATION_slvs_ec_COREI2C_slvs_ec_COREI2C_H_
#define APPLICATION_slvs_ec_COREI2C_slvs_ec_COREI2C_H_


#include "../../src/platform/drivers/fpga_ip/CoreI2C/core_i2c.h"
#include "drivers/fpga_ip/CoreGPIO/core_gpio.h"
#include "polarfire-eval-kit/miv-rv32-design/fpga_design_config/fpga_design_config.h"

#define CAM1_RST GPIO_8
#define CAM2_RST GPIO_7
#define CAM_CLK_EN GPIO_9
/*I2C Addresses*/
#define SLVS_EC_1_DEV_REG  (0x1A )	//After adjusting for shift
#define SLVS_EC_2_DEV_REG  (0x10)	//After adjusting for shift

void slvs_ec_cam_reginit(uint8_t );
void slvs_ec_cam_init(void);
void slvs_ec_cam_standby_en_dis(uint8_t);

#endif /* APPLICATION_slvs_ec_COREI2C_slvs_ec_COREI2C_H_ */
