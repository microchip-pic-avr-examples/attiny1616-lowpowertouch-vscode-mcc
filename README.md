<!-- Please do not change this logo with link -->

<a target="_blank" href="https://www.microchip.com/" id="top-of-page">
   <picture>
      <source media="(prefers-color-scheme: light)" srcset="images/mchp_logo_light.png" width="350">
      <source media="(prefers-color-scheme: dark)" srcset="images/mchp_logo_dark.png" width="350">
      <img alt="Microchip Technologies Inc." src="https://www.microchip.com/content/experience-fragments/mchp/en_us/site/header/master/_jcr_content/root/responsivegrid/header/logo.coreimg.100.300.png/1605828081463/microchip.png">
   </picture>
</a>

# Low-Power Touch Using ATtiny1616 Microcontroller

 ## Overview

This example demonstrates a low‑power touch application implemented with the ATtiny1616. The project uses three sensors configured as buttons which are also grouped into a lumped sensor. The QTouch library utilizes the event system to achieve low‑power operation and when using the event system, only one sensor can be designated as the low‑power sensor. To enable all three sensors to function as wake‑up sources, they are grouped into a lumped sensor and that lumped sensor is configured as the low‑power sensor, allowing any of the three sensors to trigger a wake‑up.

 ## Related Documentation

 - [ATtiny1616 Data Sheet](https://ww1.microchip.com/downloads/en/DeviceDoc/ATtiny1614-16-17-DataSheet-DS40002204A.pdf)
 - [Touch Sensing Online Documentation](https://onlinedocs.microchip.com/oxy/GUID-1B9D4635-2151-4E5D-9BFB-EE9E513397AC-en-US-16/index.html)
 - [Capacitive Touch Sensor Design Guide AN2934](https://onlinedocs.microchip.com/oxy/GUID-A8A0085D-58D1-4E41-A07D-B93BFDE11AFE-en-US-4/index.html)

## Software Used

 - [MPLAB® Tools for VS Code® v1.2.5 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-tools-vs-code)
 - [MPLAB® XC8 Compiler v3.10 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers/xc8)
 - [Microchip ATtiny Series Device Support v3.4.278 or newer](https://packs.download.microchip.com/)

## Software Setup

MPLAB Tools for VS Code is used for generating software libraries, writing code, and debugging the application. MPLAB Tools for VS Code includes the Microchip Code Configurator (MCC) for generating drivers and libraries for the MCU, making it easy to prototype an application quickly.

## Project Configuration

#### Touch Sensor Setup

To setup the low-power touch sensor, the Touch Configurator Plugin in the MCC is used. When the plugin is opened, follow the steps to create the desired touch sensors. In this case, configure three buttons, select all three buttons and create a lump sensor. Then, select the lump sensor and configure it as low power.

 ![attiny1616_lowpowersensor](./images/attiny1616_lowpowersensor.png)

Configure the required parameters and complete the steps required in the important notes.

 ![attiny1616_importantnotes](./images/attiny1616_importantnotes.png)

It is recommended to configure a button and tune it with the help of Data Visualizer before configuring it as low power. Once the button is tuned, the Data Visualizer should be disabled and the button can be configured as low power.

#### Touch Parameters

The touch parameters that affect low-power operation are:

- Digital oversampling
- Low-power measurement period
- Low-power drift wake-up period
- Charge Share Delay (CSD)

Higher digital oversampling increases current consumption. Similarly, less frequent low‑power measurement period and drift wake-up period reduce current usage. These parameters should be adjusted according to the application requirements.

CSD also influences current consumption. Shorter CSD helps reduce current. However, the appropriate values depend on the sensor size. Larger sensors typically require longer delays, while smaller sensors can use shorter times, provided the sensor is fully charged and proper charge transfer is maintained.

#### PTC Clock

The PTC should operate at the maximum recommended speed to achieve the lowest possible current consumption.

In case of the ATtiny1616, achieving the maximum PTC frequency can be challenging. In most PTC devices, the maximum PTC frequency is 2 MHz, but for the ATtiny1616 it is limited to 1.5 MHz. This frequency cannot be achieved using the available internal clock configurations. The closest achievable PTC frequency is 1.25 MHz, which can be obtained by operating the device at 5 MHz and setting the prescaler divider to 4.

 ![attiny1616_PTC](./images/attiny1616_PTC.png)

#### Operating Clock Frequency and Supply Voltage

A higher system clock frequency increases current consumption because tasks are completed more quickly. To minimize current usage, configure the system clock to the lowest frequency that still meets the application’s performance requirements.

A higher supply voltage results in increased current consumption.

#### Pin Configuration

Unused pins should not be left floating, as this can lead to current leakage. To prevent this, Digital Input Buffer must be disabled for all such pins and they should be configured either as OUTPUT and driven LOW or as INPUT with an enabled pull‑up resistor. This configuration helps minimize leakage and reduce overall device current.

 ![attiny1616_pins](./images/attiny1616_pins.png)

#### Configuration Bits

Disable the watchdog timer (WDT) and Brown-Out Reset (BOR).


### Configuration of the Example Project

| Parameter                     | Value              |
|-------------------------------|--------------------|
| No of buttons                 | 3 + 1 (lumped)     |
| System Clock                  | 5 MHz              |
| PTC prescaler                 | 4                  |
| Charge Share Delay            | 0                  |
| Digital oversampling          | 16                 |
| Touch measurement period      | 20 ms              |
| Low-power measurement period  | 128 ms             |
| Low-power drift wake-up period| 2s                 |
| Touch inactivity timeout      | 5s                 |


| Supply Voltage               | Measured Current   |
|------------------------------|--------------------|
| 1.8V                         | 10.4 uA            |
| 3.3V                         | 16.6 uA            |
| 5V                           | 25.7 uA            |


## Operation

Once the desired project is generated, build and program the device. After the device is programmed, it will stay active and go into sleep after the touch inactivity period. When any of the three sensors is touched, the device will wake up.

## Conclusion

This code example explains the steps to be followed when creating a low-power touch application. The MCC and the touch configurator plugin make it easy to set up and configure the application.