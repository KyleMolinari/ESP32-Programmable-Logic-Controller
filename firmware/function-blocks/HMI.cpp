FUNCTION_BLOCK HMI
VAR_INPUT
	DI1 : bool;
	DI2 : bool;
	DI3 : bool;
	DI4 : bool;
	DO1 : bool;
	DO2 : bool;
	DO3 : bool;
	DO4 : bool;
	AI1 : uint;
	AI2 : uint;
	AO1 : uint;
	AO2 : uint;
	EC11_BUTTON : bool;
	EC11_A : bool;
	EC11_B : bool;
	BOOT : bool;
	ALARM1 : bool;
	ALARM2 : bool;
	ALARM3 : bool;
	WARNING1 : bool;
	WARNING2 : bool;
	WARNING3 : bool;
	TEMPERATURE : real;
	PRESSURE : real;
END_VAR
/* ================================================================
 *  C/C++ FUNCTION BLOCK - HMI - Display and Menu Navigation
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
 *  This is a function block which takes all variables as input to 
 *  control the HMI display and menu navigation inputs
 * 
 *  Note that user defined functions will not run in OpenPLC 
 *  function blocks - setup() and loop() are the only functions
 *  that can be called
 * 
 * ================================================================ */



#include <Arduino.h>
#include <stdio.h>
#include <stdint.h>
#include <stdbool.h>
#include <TFT_eSPI.h>
#include <WiFi.h>
#include "time.h"
#include "esp_system.h"
#include <ESP32RotaryEncoder.h>
#include <Wire.h>
#include <SPI.h>
#include <Adafruit_BMP280.h>

// // BMP280
// Adafruit_BMP280 bmp; // use I2C interface
// Adafruit_Sensor *bmp_temp = bmp.getTemperatureSensor();
// Adafruit_Sensor *bmp_pressure = bmp.getPressureSensor();

// Rotary Encoder Setup
RotaryEncoder rotaryEncoder(14, 13);

// Reset Reason
String resetReason;

float ADCscale = 3.79;


// Wifi Network Credentials
const char* ssid = "SSID"; //Change to your SSID
const char* password = "PASSWORD"; //Change to your password
IPAddress localIP;

// Time Server Settings
const char* ntpServer = "pool.ntp.org";
// Offset from GMT in seconds (e.g., -18000 for GMT-5, 3600 for GMT+1)
const long  gmtOffset_sec = -28800; 
// Daylight saving time offset in seconds (e.g., 3600 if applicable, 0 otherwise)
const int   daylightOffset_sec = 3600; 

char dateString[14];
char timeString[9];
String macAddress;

struct tm timeinfo;
bool timeconfig = false;


TFT_eSPI tft = TFT_eSPI();
TFT_eSprite sprite = TFT_eSprite(&tft);  


// ---------------------------------------------------------------------------

int currentPage = 0;
bool lastButton = false;

unsigned long startMillis = 0;
unsigned long lastRefresh = 0;

// Previous state tracking
bool prevDI1 = false, prevDI2 = false, prevDI3 = false, prevDI4 = false;
bool prevDO1 = false, prevDO2 = false, prevDO3 = false, prevDO4 = false;

bool prevALARM1 = false, prevALARM2 = false, prevALARM3 = false, prevAnyALARM = false;
bool prevWARNING1 = false, prevWARNING2 = false, prevWARNING3 = false, prevAnyWARNING = false;
bool prevManualMode = false;

int prevAI1 = -1;
int prevAI2 = -1;
int prevAO1 = -1;
int prevAO2 = -1;

int prevPage = -1;

unsigned long prevSeconds = 0;

// ---------------- GRAPH DATA ----------------
#define GRAPH_POINTS 19
float AI1_history[GRAPH_POINTS];
float AI2_history[GRAPH_POINTS];
float AO1_history[GRAPH_POINTS];
float AO2_history[GRAPH_POINTS];
int graphIndex = 0;

//----------------- ALARM VARIABLES -----------
bool anyALARM = false;
bool anyWARNING = false;
bool ManualMode = false;

int activeALARMs = 0;
int activeWARNINGs = 0;

// ================= EVENT LOG STORAGE =================
#define EVENT_LOG_SIZE 14

String eventLog[EVENT_LOG_SIZE];
unsigned long eventTime[EVENT_LOG_SIZE];

int eventIndex = 0;
bool eventLogUpdate = true;   // forces redraw when new event added

void setup()
{ 
  WiFi.begin(ssid, password);

  rotaryEncoder.setEncoderType( EncoderType::HAS_PULLUP );
  rotaryEncoder.setBoundaries( 0, 5, true );
  rotaryEncoder.begin();
  rotaryEncoder.setEncoderValue(currentPage);

  // bmp.begin(0x76, 0x58);
  //   /* Default settings from datasheet. */
  //   bmp.setSampling(Adafruit_BMP280::MODE_NORMAL,     /* Operating Mode. */
  //                   Adafruit_BMP280::SAMPLING_X2,     /* Temp. oversampling */
  //                   Adafruit_BMP280::SAMPLING_X16,    /* Pressure oversampling */
  //                   Adafruit_BMP280::FILTER_X16,      /* Filtering. */
  //                   Adafruit_BMP280::STANDBY_MS_500); /* Standby time. */


  tft.init();
  tft.setRotation(2);
  tft.fillScreen(TFT_BLACK);

  tft.setTextFont(2);
  tft.setTextSize(1);

  sprite.setColorDepth(8);
  sprite.setTextFont(2);
  sprite.setTextSize(1);

  if(sprite.createSprite(240, 160) == nullptr){
    //Sprite Failed
    tft.setCursor(120, 120);
    tft.setTextColor(TFT_RED, TFT_BLACK);
    tft.print("SPRITE FAILED");
  }

  startMillis = millis();

  esp_reset_reason_t reason = esp_reset_reason();

  switch (reason) {
    case 1:  resetReason="POWERON_RESET"; break;          /**<1,  Vbat power on reset*/
    case 3:  resetReason="SOFTWARE_RESET"; break;               /**<3,  Software reset digital core*/
    case 4:  resetReason="WATCHDOG_RESET"; break;             /**<4,  Legacy watch dog reset digital core*/
    case 5:  resetReason="DEEPSLEEP_RESET"; break;        /**<5,  Deep Sleep reset digital core*/
    case 6:  resetReason="SDIO_RESET"; break;             /**<6,  Reset by SLC module, reset digital core*/
    case 7:  resetReason="TG0_WATCHDOG_RESET"; break;       /**<7,  Timer Group0 Watch dog reset digital core*/
    case 8:  resetReason="TG1_WATCHDOG_RESET"; break;       /**<8,  Timer Group1 Watch dog reset digital core*/
    case 9:  resetReason="RTC_WATCHDOG_RESET"; break;       /**<9,  RTC Watch dog Reset digital core*/
    case 10: resetReason="INTRUSION_RESET"; break;        /**<10, Instrusion tested to reset CPU*/
    case 11: resetReason="TG_CPU_RESET"; break;        /**<11, Time Group reset CPU*/
    case 12: resetReason="SW_CPU_RESET"; break;           /**<12, Software reset CPU*/
    case 13: resetReason="RTC_WATCHDOG_CPU_RESET"; break;       /**<13, RTC Watch dog Reset CPU*/
    case 14: resetReason="EXT_CPU_RESET"; break;          /**<14, for APP CPU, reset by PRO CPU*/
    case 15: resetReason="BROWNOUT_RESET"; break; /**<15, Reset when the vdd voltage is not stable*/
    case 16: resetReason="RTC_WATCHDOG_RTC_RESET"; break;       /**<16, RTC Watch dog reset digital core and rtc module*/
    default: resetReason="NO_MEAN";
  }
}

void loop()
{
  //Configure time first time wifi is connected
  if (!timeconfig && WiFi.status() == WL_CONNECTED) 
  {
      configTime(gmtOffset_sec, daylightOffset_sec, ntpServer);
      timeconfig = true;
      localIP = WiFi.localIP();
      macAddress = WiFi.macAddress();
  }

  //-----------------------EC11 Page Navigation Logic-----------------------
  
  currentPage = rotaryEncoder.getEncoderValue();

  if (lastButton && !EC11_BUTTON)
  {
    //Button pressed
    //Do something here
    EC11_BUTTON = EC11_BUTTON;
    
  }
  
  lastButton = EC11_BUTTON;
  

  // --------------------- Calculate uptime DDD:HH:MM:SS ---------------------
  unsigned long uptimeSeconds = (millis() - startMillis) / 1000;

  unsigned long days = uptimeSeconds / 86400;
  unsigned long hours = (uptimeSeconds % 86400) / 3600;
  unsigned long minutes = (uptimeSeconds % 3600) / 60;
  unsigned long seconds = uptimeSeconds % 60;

  // --------------------- ALARM/WARNING summary -----------------------------
  activeALARMs = 0;
  // ALARM1 = DI1; //E Stop
  // ALARM2 = AI1 > 50000; //Critical Temperature
  // ALARM3 = false;
  prevAnyALARM = anyALARM;
  anyALARM = (ALARM1 || ALARM2 || ALARM3);
  if (ALARM1) activeALARMs++;
  if (ALARM2) activeALARMs++;
  if (ALARM3) activeALARMs++;

  activeWARNINGs = 0;
  // WARNING1 = AI1 > 30000; //High Temperature
  // WARNING2 = false;
  // WARNING3 = false;
  prevAnyWARNING = anyWARNING;
  anyWARNING = (WARNING1 || WARNING2 || WARNING3);
  if (WARNING1) activeWARNINGs++;
  if (WARNING2) activeWARNINGs++;
  if (WARNING3) activeWARNINGs++;

  // -------------------------Event Log Setup--------------------------------------
  // -------- ALARM Events --------
  if (ALARM1 != prevALARM1)
  {
    eventLog[eventIndex] = ALARM1 ? "ALRM1 ACTV             " : "ALRM1 CLR              ";
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevALARM1 = ALARM1;
  }

  if (ALARM2 != prevALARM2)
  {
    eventLog[eventIndex] = ALARM2 ? "ALRM2 ACTV             " : "ALRM2 CLR              ";
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevALARM2 = ALARM2;
  }

  if (ALARM3 != prevALARM3)
  {
    eventLog[eventIndex] = ALARM3 ? "ALRM3 ACTV             " : "ALRM3 CLR              ";
    eventTime[eventIndex] = millis();
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevALARM3 = ALARM3;
  }

  // -------- WARNING Events --------
  if (WARNING1 != prevWARNING1)
  {
    eventLog[eventIndex] = WARNING1 ? "WARN1 ACTV             " : "WARN1 CLR              ";
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevWARNING1 = WARNING1;
  }

  if (WARNING2 != prevWARNING2)
  {
    eventLog[eventIndex] = WARNING2 ? "WARN2 ACTV             " : "WARN2 CLR              ";
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevWARNING2 = WARNING2;
  }

  if (WARNING3 != prevWARNING3)
  {
    eventLog[eventIndex] = WARNING3 ? "WARN3 ACTV             " : "WARN3 CLR              ";
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevWARNING3 = WARNING3;
  }

  // -------- Overall System Events --------
  bool showSystemEvents = false;
  if (showSystemEvents && anyALARM != prevAnyALARM)
  {
    eventLog[eventIndex] = anyALARM ? "SYS: FAULT STATE       " : "SYS: FAULT CLR         ";
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevAnyALARM = anyALARM;
  }

  if (showSystemEvents && anyWARNING != prevAnyWARNING)
  {
    eventLog[eventIndex] = anyWARNING ? "SYS: WARN STATE        " : "SYS: WARN CLR          ";
    eventTime[eventIndex] = millis();
    eventIndex = (eventIndex + 1) % EVENT_LOG_SIZE;
    eventLogUpdate = true;
    prevAnyWARNING = anyWARNING;
  }

  // Refresh throttle
  if (millis() - lastRefresh < 100) return;
  lastRefresh = millis();

  // --------------------- Redraw full page if page changed ---------------------
  if (currentPage != prevPage)
  {
    tft.fillScreen(TFT_BLACK);
    prevPage = currentPage;

    // Force update redraw
    prevDI1 = !DI1; prevDI2 = !DI2; prevDI3 = !DI3; prevDI4 = !DI4;
    prevDO1 = !DO1; prevDO2 = !DO2; prevDO3 = !DO3; prevDO4 = !DO4;

    prevAnyALARM = !anyALARM;
    prevAnyWARNING = !anyWARNING;
    eventLogUpdate = true;

    prevAI1 = AI1 - 1;
    prevAI2 = AI2 - 1;
    prevAO1 = AO1 - 1;
    prevAO2 = AO2 - 1;

    prevSeconds = uptimeSeconds - 1;
  }

  // --------------------- HEADER BAR ---------------------
  if (anyALARM != prevAnyALARM || anyWARNING != prevAnyWARNING || uptimeSeconds != prevSeconds)
  {
    prevSeconds = uptimeSeconds;

    tft.fillRect(0, 0, 240, 28, TFT_DARKGREY);

    tft.setTextColor(TFT_WHITE, TFT_DARKGREY);
    tft.setCursor(6, 8);

    switch(currentPage)
    {
      case 0: tft.print("OVERVIEW"); break;
      case 1: tft.print("I/O MONITOR"); break;
      case 2: tft.print("ALARMS/WARNINGS"); break;
      case 3: tft.print("SYSTEM"); break;
      case 4: tft.print("ANALOG I/O GRAPH"); break;
      case 5: tft.print("EVENT LOG"); break;
    }

    if (ManualMode)
    {
      tft.fillCircle(200, 14, 6, TFT_BLUE);
      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);
      tft.setCursor(212, 8);
      tft.print("MAN");
    }
    else if (anyALARM)
    {
      tft.fillCircle(200, 14, 6, TFT_RED);
      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);
      tft.setCursor(212, 8);
      tft.print("FLT");
    }
    else if (anyWARNING)
    {
      tft.fillCircle(200, 14, 6, TFT_YELLOW);
      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);
      tft.setCursor(212, 8);
      tft.print("WRN");
    }
    else
    {
      tft.fillCircle(200, 14, 6, TFT_GREEN);
      tft.setTextColor(TFT_WHITE, TFT_DARKGREY);
      tft.setCursor(212, 8);
      tft.print("RUN");
    }
  }

  // =======================================================================
  // PAGE 0: OVERVIEW (Circle indicators)
  // =======================================================================
  if (currentPage == 0)
  {
    // Uptime line
    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(10, 35);
    tft.print("UPTIME: ");

    char uptimeStr[25];
    sprintf(uptimeStr, "%03lu:%02lu:%02lu:%02lu", days, hours, minutes, seconds);

    tft.setTextColor(TFT_CYAN, TFT_BLACK);
    tft.setCursor(85, 35);
    tft.print(uptimeStr);

    // Section titles
    tft.setTextColor(TFT_YELLOW, TFT_BLACK);
    tft.setCursor(20, 60); tft.print("INPUTS");
    tft.setCursor(150, 60); tft.print("OUTPUTS");

    // Labels
    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(20, 85);  tft.print("I1");
    tft.setCursor(20, 110); tft.print("I2");
    tft.setCursor(20, 135); tft.print("I3");
    tft.setCursor(20, 160); tft.print("I4");

    tft.setCursor(150, 85);  tft.print("Q1");
    tft.setCursor(150, 110); tft.print("Q2");
    tft.setCursor(150, 135); tft.print("Q3");
    tft.setCursor(150, 160); tft.print("Q4");

    // Input circles
    if (prevDI1 != DI1) { tft.fillCircle(60, 90, 7, DI1 ? TFT_GREEN : TFT_DARKGREY); prevDI1 = DI1; }
    if (prevDI2 != DI2) { tft.fillCircle(60, 115, 7, DI2 ? TFT_GREEN : TFT_DARKGREY); prevDI2 = DI2; }
    if (prevDI3 != DI3) { tft.fillCircle(60, 140, 7, DI3 ? TFT_GREEN : TFT_DARKGREY); prevDI3 = DI3; }
    if (prevDI4 != DI4) { tft.fillCircle(60, 165, 7, DI4 ? TFT_GREEN : TFT_DARKGREY); prevDI4 = DI4; }

    // Output circles
    if (prevDO1 != DO1) { tft.fillCircle(190, 90, 7, DO1 ? TFT_GREEN : TFT_DARKGREY); prevDO1 = DO1; }
    if (prevDO2 != DO2) { tft.fillCircle(190, 115, 7, DO2 ? TFT_GREEN : TFT_DARKGREY); prevDO2 = DO2; }
    if (prevDO3 != DO3) { tft.fillCircle(190, 140, 7, DO3 ? TFT_GREEN : TFT_DARKGREY); prevDO3 = DO3; }
    if (prevDO4 != DO4) { tft.fillCircle(190, 165, 7, DO4 ? TFT_GREEN : TFT_DARKGREY); prevDO4 = DO4; }

    // ALARM/WARNING summary box
    tft.drawRect(10, 190, 220, 40, TFT_DARKGREY);
    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(30, 200);
    tft.print("ALRM: ");
    tft.setTextColor(anyALARM ? TFT_RED : TFT_GREEN, TFT_BLACK);
    tft.setCursor(80, 200);
    tft.print(activeALARMs);

    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(140, 200);
    tft.print("WARN: ");
    tft.setTextColor(anyWARNING ? TFT_YELLOW : TFT_GREEN, TFT_BLACK);
    tft.setCursor(190, 200);
    tft.print(activeWARNINGs);


    // //TEST BMP280
    // sensors_event_t temp_event, pressure_event;
    // bmp_temp->getEvent(&temp_event);
    // bmp_pressure->getEvent(&pressure_event);

    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(30, 240);
    tft.print("TEMP: ");
    tft.setCursor(80, 240);
    tft.print(TEMPERATURE);
    tft.setCursor(130, 240);
    tft.print("°C");

    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(30, 260);
    tft.print("PRES: ");
    tft.setCursor(80, 260);
    tft.print(PRESSURE);
    tft.setCursor(130, 260);
    tft.print("kPa");

  }

  // =======================================================================
  // PAGE 1: I/O MONITOR (Inputs left, Outputs right)
  // =======================================================================
  if (currentPage == 1)
  {
    // Titles
    tft.setTextColor(TFT_YELLOW, TFT_BLACK);
    tft.setCursor(20, 40); tft.print("INPUTS");
    tft.setCursor(145, 40); tft.print("OUTPUTS");

    // Input labels
    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(20, 65);  tft.print("I1:");
    tft.setCursor(20, 90);  tft.print("I2:");
    tft.setCursor(20, 115); tft.print("I3:");
    tft.setCursor(20, 140); tft.print("I4:");

    // Output labels
    tft.setCursor(145, 65);  tft.print("Q1:");
    tft.setCursor(145, 90);  tft.print("Q2:");
    tft.setCursor(145, 115); tft.print("Q3:");
    tft.setCursor(145, 140); tft.print("Q4:");

    // Inputs circles
    if (prevDI1 != DI1) { tft.fillCircle(60, 72, 6, DI1 ? TFT_GREEN : TFT_DARKGREY); prevDI1 = DI1; }
    if (prevDI2 != DI2) { tft.fillCircle(60, 97, 6, DI2 ? TFT_GREEN : TFT_DARKGREY); prevDI2 = DI2; }
    if (prevDI3 != DI3) { tft.fillCircle(60, 122, 6, DI3 ? TFT_GREEN : TFT_DARKGREY); prevDI3 = DI3; }
    if (prevDI4 != DI4) { tft.fillCircle(60, 147, 6, DI4 ? TFT_GREEN : TFT_DARKGREY); prevDI4 = DI4; }

    // Outputs circles
    if (prevDO1 != DO1) { tft.fillCircle(190, 72, 6, DO1 ? TFT_GREEN : TFT_DARKGREY); prevDO1 = DO1; }
    if (prevDO2 != DO2) { tft.fillCircle(190, 97, 6, DO2 ? TFT_GREEN : TFT_DARKGREY); prevDO2 = DO2; }
    if (prevDO3 != DO3) { tft.fillCircle(190, 122, 6, DO3 ? TFT_GREEN : TFT_DARKGREY); prevDO3 = DO3; }
    if (prevDO4 != DO4) { tft.fillCircle(190, 147, 6, DO4 ? TFT_GREEN : TFT_DARKGREY); prevDO4 = DO4; }

    // Analog Inputs & AO1 at bottom
    if (prevAI1 != AI1 || prevAI2 != AI2 || prevAO1 != AO1 || prevAO2 != AO2)
    {
      prevAI1 = AI1; prevAI2 = AI2; prevAO1 = AO1; prevAO2 = AO2;

      float vai1 = (AI1 / 65535.0) * 3.3 * ADCscale; //added 3.79 factor cause esp32 is clipping anything past 1.8V - workaround is to use 0-10V analog input mode voltage divider to scale real 0-3.3V input down then software scale back up
      float vai2 = (AI2 / 65535.0) * 3.3 * ADCscale;
      float vao1 = (AO1 / 65535.0) * 3.3 * ADCscale;
      float vao2 = (AO2 / 65535.0) * 3.3 * ADCscale;

      char buf[30];
      
      //tft.fillRect(10, 170, 220, 50, TFT_BLACK); 

      tft.setTextColor(TFT_CYAN, TFT_BLACK); 
      tft.setCursor(10, 170); sprintf(buf, "AI1: %.2f V", vai1); tft.print(buf);
      tft.setCursor(10, 190); sprintf(buf, "AI2: %.2f V", vai2); tft.print(buf);
      tft.setCursor(120, 170); sprintf(buf, "AO1: %.2f V", vao1); tft.print(buf);
      tft.setCursor(120, 190); sprintf(buf, "AO2: %.2f V", vao2); tft.print(buf);
    }
  }

  // =======================================================================
  // PAGE 2: ALARMS
  // =======================================================================
  if (currentPage == 2)
  {
    // Column Headers
    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(10, 40);
    tft.print("ALARMS");

    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(130, 40);
    tft.print("WARNINGS");

    // Counts
    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(10, 60);
    tft.print("Active: ");
    tft.setTextColor(anyALARM ? TFT_RED : TFT_WHITE, TFT_BLACK);
    tft.print(activeALARMs);

    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(130, 60);
    tft.print("Active: ");
    tft.setTextColor(anyWARNING ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);
    tft.print(activeWARNINGs);

    // Divider line
    tft.drawLine(120, 40, 120, 180, TFT_DARKGREY);

    // -----------------------------
    // ALARMS LEFT SIDE
    // -----------------------------
    int yA1 = 90;
    int yA2 = 115;
    int yA3 = 140;


    // ALARM 1
    tft.setCursor(10, yA1);
    tft.setTextColor(ALARM1 ? TFT_RED : TFT_WHITE, TFT_BLACK);
    tft.print("CRIT TEMP");

    // Should change the code here to follow the same format as the other circles which only update when theres a change
    //if (prevDI1 != DI1) { tft.fillCircle(60, 90, 7, DI1 ? TFT_GREEN : TFT_DARKGREY); prevDI1 = DI1; }

    if (ALARM1)
    {
      tft.fillCircle(105, yA1 + 7, 5, TFT_RED);
    }
    else
    {
      tft.fillCircle(105, yA1 + 7, 5, TFT_DARKGREY);
    }

    // ALARM 2
    tft.setCursor(10, yA2);
    tft.setTextColor(ALARM2 ? TFT_RED : TFT_WHITE, TFT_BLACK);
    tft.print("BLANK");

    if (ALARM2)
    {
      tft.fillCircle(105, yA2 + 7, 5, TFT_RED);
    }
    else
    {
      tft.fillCircle(105, yA2 + 7, 5, TFT_DARKGREY);
    }

    // ALARM 3
    tft.setCursor(10, yA3);
    tft.setTextColor(ALARM3 ? TFT_RED : TFT_WHITE, TFT_BLACK);
    tft.print("BLANK");

    if (ALARM3)
    {
      tft.fillCircle(105, yA3 + 7, 5, TFT_RED);
    }
    else
    {
      tft.fillCircle(105, yA3 + 7, 5, TFT_DARKGREY);
    }

    // -----------------------------
    // WARNINGS RIGHT SIDE
    // -----------------------------
    int yW1 = 90;
    int yW2 = 115;
    int yW3 = 140;

    // WARNING 1
    tft.setCursor(130, yW1);
    tft.setTextColor(WARNING1 ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);
    tft.print("HIGH TEMP");

    if (WARNING1)
    {
      tft.fillCircle(225, yW1 + 7, 5, TFT_YELLOW);
    }
    else
    {
      tft.fillCircle(225, yW1 + 7, 5, TFT_DARKGREY);
    }

    // WARNING 2
    tft.setCursor(130, yW2);
    tft.setTextColor(WARNING2 ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);
    tft.print("BLANK");

    if (WARNING2)
    {
      tft.fillCircle(225, yW2 + 7, 5, TFT_YELLOW);
    }
    else
    {
      tft.fillCircle(225, yW2 + 7, 5, TFT_DARKGREY);
    }

    // WARNING 3
    tft.setCursor(130, yW3);
    tft.setTextColor(WARNING3 ? TFT_YELLOW : TFT_WHITE, TFT_BLACK);
    tft.print("BLANK");

    if (WARNING3)
    {
      tft.fillCircle(225, yW3 + 7, 5, TFT_YELLOW);
    }
    else
    {
      tft.fillCircle(225, yW3 + 7, 5, TFT_DARKGREY);
    }

    // Footer status line
    tft.setTextColor(TFT_WHITE, TFT_BLACK);
    tft.setCursor(30, 205);
    tft.print("SYSTEM STATE: ");

    if (anyALARM){
      tft.setTextColor(TFT_RED, TFT_BLACK);
      tft.print(" FAULT   ");
    }
    else if (anyWARNING){
      tft.setTextColor(TFT_YELLOW, TFT_BLACK);
      tft.print(" WARNING ");
    }
    else{
      tft.setTextColor(TFT_GREEN, TFT_BLACK);
      tft.print(" NORMAL  ");
    }
     
  }

  // =======================================================================
  // PAGE 3: SYSTEM 
  // =======================================================================
  if (currentPage == 3)
  {
    //DEVICE INFO
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 40); tft.print("DEVICE:");
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(80, 40); tft.print("ESP32 PLC-01");


    //UPTIME
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 60); tft.print("UPTIME:");
    char uptimeStr2[25]; sprintf(uptimeStr2, "%03lu:%02lu:%02lu:%02lu", days,hours,minutes,seconds);
    tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(80, 60); tft.print(uptimeStr2);

    //ACTUAL TIME
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 80); tft.print("DATE:");
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 100); tft.print("TIME:");
    if(timeconfig)
    {
      if (getLocalTime(&timeinfo)) 
      {
        strftime(dateString, sizeof(dateString), "%b %d, %Y", &timeinfo);
        strftime(timeString, sizeof(timeString), "%H:%M:%S", &timeinfo);
        tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(80, 80); tft.print(dateString);
        tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(80, 100); tft.print(timeString);
      }
    }
    
    //Reset reason
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 120); tft.print("LAST RST:");
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(80, 120); tft.print(resetReason);
    
    //WIFI
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 180); tft.print("WIFI:");
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(50, 180);
    switch(WiFi.status())
    {
      case 0: tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.print("Idle                     "); break;
      case 1: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print("SSID Not Found           "); break;
      case 2: tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.print("Scan Complete            "); break;
      case 3: tft.setTextColor(TFT_GREEN, TFT_BLACK); tft.print("Connected                "); break;
      case 4: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print("Failed to Connect        "); break;
      case 5: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print("Connection Lost          "); break;
      case 6: tft.setTextColor(TFT_RED, TFT_BLACK); tft.print("Disconnected             "); break;
      case 255: tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.print("No WiFi Module Detected  "); break;
    }
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 200); tft.print("IP:"); tft.setCursor(50, 200); tft.print(localIP.toString());
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 220); tft.print("MAC:"); tft.setCursor(50, 220); tft.print(macAddress);
    tft.setTextColor(TFT_WHITE, TFT_BLACK); tft.setCursor(10, 240); tft.print("RSSI:"); tft.setCursor(50, 240); tft.print(WiFi.RSSI()); tft.print("dBm    ");
    
    
  }

  // =======================================================================
  // PAGE 4: Analog I/O Graph
  // =======================================================================
  if (currentPage == 4)
  {  
    // Shift in new data
    AI1_history[graphIndex] = (AI1 / 65535.0) * 3.3 * ADCscale;
    AI2_history[graphIndex] = (AI2 / 65535.0) * 3.3 * ADCscale;
    AO1_history[graphIndex] = (AO1 / 65535.0) * 3.3 * ADCscale;
    AO2_history[graphIndex] = (AO2 / 65535.0) * 3.3 * ADCscale;
    graphIndex = (graphIndex + 1) % GRAPH_POINTS;

    // Clear smaller graph area
    sprite.fillRect(10, 10-1, 220+3, 140+4, TFT_BLACK);

    // Draw axes
    sprite.drawRect(10, 10, 220, 140, TFT_WHITE);

    // Draw horizontal gridlines + voltage labels
    sprite.setTextColor(TFT_WHITE, TFT_BLACK);
    for (int i = 0; i <= 3; i++)
    {
      int y = 150 - int(i * 140.0 / 3.3);
      sprite.drawLine(10, y, 230, y, TFT_DARKGREY);
      char label[5]; sprintf(label, "%.1f", (float)i);
      sprite.setCursor(0, y - 4); sprite.print(label);
    }


    // Draw graph points
    for (int i = 0; i < GRAPH_POINTS; i++)
    { 
      int lastx, lasty1, lasty2, lasty3, lasty4;
      int idx = (graphIndex + i) % GRAPH_POINTS;
      int x = 30 + i * 10;
      int y1 = 150 - int(AI1_history[idx] / 3.3 * 140);
      int y2 = 150 - int(AI2_history[idx] / 3.3 * 140);
      int y3 = 150 - int(AO1_history[idx] / 3.3 * 140);
      int y4 = 150 - int(AO2_history[idx] / 3.3 * 140);
      
      
      //maybe add lines connecting each point
      if(i>0)
      {
        sprite.drawLine(lastx, lasty1, x, y1, TFT_CYAN);
        sprite.drawLine(lastx, lasty2, x, y2, TFT_GREEN);
        sprite.drawLine(lastx, lasty3, x, y3, TFT_MAGENTA);
        sprite.drawLine(lastx, lasty4, x, y4, TFT_YELLOW);
      }

      sprite.fillCircle(x, y1, 1, TFT_CYAN);
      sprite.fillCircle(x, y2, 1, TFT_GREEN);
      sprite.fillCircle(x, y3, 1, TFT_MAGENTA);
      sprite.fillCircle(x, y4, 1, TFT_YELLOW);

      lastx = x; lasty1 = y1, lasty2 = y2, lasty3 = y3, lasty4 = y4;
    }

    // Voltages at bottom
    float vai1 = (AI1 / 65535.0) * 3.3 * ADCscale;
    float vai2 = (AI2 / 65535.0) * 3.3 * ADCscale;
    float vao1 = (AO1 / 65535.0) * 3.3 * ADCscale;
    float vao2 = (AO2 / 65535.0) * 3.3 * ADCscale;

    sprite.pushSprite(0, 30);

    char buf[30];

    tft.setTextColor(TFT_CYAN, TFT_BLACK); tft.setCursor(5, 200); sprintf(buf, "AI1: %.2f V", vai1); tft.print(buf);
    tft.setTextColor(TFT_GREEN, TFT_BLACK); tft.setCursor(5, 220); sprintf(buf, "AI2: %.2f V", vai2); tft.print(buf);
    tft.setTextColor(TFT_MAGENTA, TFT_BLACK); tft.setCursor(5, 240); sprintf(buf, "AO1: %.2f V", vao1); tft.print(buf);
    tft.setTextColor(TFT_YELLOW, TFT_BLACK); tft.setCursor(5, 260); sprintf(buf, "AO2: %.2f V", vao2); tft.print(buf);

  }

  // =======================================================================
  // PAGE 5: EVENT LOG
  // =======================================================================
  if (currentPage == 5)
  {
    if (eventLogUpdate || (prevPage != currentPage))
    {
      eventLogUpdate = false;

      // Clear main area (everything under header)
      //tft.fillRect(0, 30, 240, 210, TFT_BLACK);

      tft.setTextSize(1);

      int y = 35;  
      int lineHeight = 20;

      // Print oldest first -> newest last
      for (int i = 0; i < EVENT_LOG_SIZE; i++)
      {
        int idx = (eventIndex + i) % EVENT_LOG_SIZE;

        if (eventLog[idx].length() == 0)
          continue;

        unsigned long t = eventTime[idx] / 1000;

        unsigned long days = t / 86400;
        unsigned long hours = (t % 86400) / 3600;
        unsigned long mins = (t % 3600) / 60;
        unsigned long secs = (t % 60);

        char timeStr[20];
        sprintf(timeStr, "%02lu:%02lu:%02lu", hours, mins, secs);

        // Print timestamp
        tft.setCursor(5, y);
        tft.setTextColor(TFT_WHITE, TFT_BLACK);
        tft.print(timeStr);

        // Pick color based on type
        if (eventLog[idx].startsWith("ALRM"))
          tft.setTextColor(TFT_RED, TFT_BLACK);
        else if (eventLog[idx].startsWith("WARN"))
          tft.setTextColor(TFT_YELLOW, TFT_BLACK);
        else
          tft.setTextColor(TFT_CYAN, TFT_BLACK);

        

        // Print message
        tft.setCursor(70, y);
        tft.print(eventLog[idx]);

        y += lineHeight;

        if (y > 305)
          break;
      }
    }
  }


}