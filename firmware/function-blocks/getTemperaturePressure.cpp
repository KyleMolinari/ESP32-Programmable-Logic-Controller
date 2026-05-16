FUNCTION_BLOCK getTemperaturePressure
VAR_OUTPUT
	TEMP : real;
	PRES : real;
END_VAR
/* ================================================================
 *  C/C++ FUNCTION BLOCK - getTemperaturePressure
 *
 *  ---------------------------------------------------------------
 *  - This function block runs **in sync** with the PLC runtime.
 *  - The `setup()` function is called once when the block initializes.
 *  - The `loop()` function is called at every PLC scan cycle.
 *  - Block input and output variables declared in the variable table
 *    can be accessed directly by name in this C/C++ code.
 *
 *  This block executes as part of the main PLC process and follows
 *  the configured scan time in the Resources. Use it for real-time
 *  control logic, fast I/O operations, or any C-based algorithms.
 * 
 *  This function block communicates with the BMP280 sensor through
 *  I2C and outputs the temperature and pressure as variables in
 *  the ladder logic
 * ================================================================ */

#include <stdio.h>
#include <stdint.h>
#include <stdbool.h>
#include <Wire.h>
#include <SPI.h>
#include <Adafruit_BMP280.h>

Adafruit_BMP280 bmp; // use I2C interface
Adafruit_Sensor *bmp_temp = bmp.getTemperatureSensor();
Adafruit_Sensor *bmp_pressure = bmp.getPressureSensor();

// Called once when the block is initialized
void setup()
{
    bmp.begin(0x76, 0x58);
    /* Default settings from datasheet. */
    bmp.setSampling(Adafruit_BMP280::MODE_NORMAL,     /* Operating Mode. */
                    Adafruit_BMP280::SAMPLING_X2,     /* Temp. oversampling */
                    Adafruit_BMP280::SAMPLING_X16,    /* Pressure oversampling */
                    Adafruit_BMP280::FILTER_X16,      /* Filtering. */
                    Adafruit_BMP280::STANDBY_MS_500); /* Standby time. */
}

// Called at every PLC scan cycle
void loop()
{
    sensors_event_t temp_event, pressure_event;
    bmp_temp->getEvent(&temp_event);
    bmp_pressure->getEvent(&pressure_event);

    float _TEMP = temp_event.temperature;
    float _PRES = pressure_event.pressure;

    TEMP = _TEMP; //Celsius
    PRES = _PRES/10.0; // convert to kPa
}