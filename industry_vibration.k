namespace industry_vibration;

import std;
import .internal.industry_vibration_core;

struct BandStats {
    ok:       bool = false,
    rc:       i64  = 0,
    energy:   i64  = 0,
    peak_bin: i64  = -1,
    severity: i64  = 0,
}

inline fn vibration_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_frequency_band_bounds";
}

inline fn band_energy(amps: const i64[:], lo_bin: i64, hi_bin: i64) -> BandStats {
    if amps.len == 0 || lo_bin < 0 || hi_bin < lo_bin || hi_bin >= amps.len {
        return BandStats { ok: false, rc: 1, .. };
    }
    var energy: i64 = 0;
    var peak_i = lo_bin;
    var peak_v = if amps[lo_bin] < 0 { -amps[lo_bin] } else { amps[lo_bin] };
    for i in lo_bin..(hi_bin + 1) {
        energy += amps[i] * amps[i];
        let a = if amps[i] < 0 { -amps[i] } else { amps[i] };
        if a > peak_v { peak_v = a; peak_i = i; }
    }
    return BandStats { ok: true, rc: 0, energy: energy, peak_bin: peak_i, severity: industry_vibration_core::severity_level(energy) };
}
