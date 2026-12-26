// How warm iOS says the device is (B1728): 0 cool, 1 fair, 2 serious, 3 critical; and whether Low Power Mode is on.
// Device/HeatGuard.cs asks every few seconds and draws less before the phone gets hot in the hand.
#import <Foundation/Foundation.h>

extern "C" int AHC_ThermalState()
{
    return (int)[[NSProcessInfo processInfo] thermalState];
}

extern "C" int AHC_LowPower()
{
    return [[NSProcessInfo processInfo] isLowPowerModeEnabled] ? 1 : 0;
}
