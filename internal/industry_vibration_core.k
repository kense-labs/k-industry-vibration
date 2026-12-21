namespace industry_vibration_core;

import std;

inline fn severity_level(energy: i64) -> i64 {
    if energy >= 1000 { return 2; } // alarm
    if energy >= 250 { return 1; }  // warn
    return 0;                       // normal
}
