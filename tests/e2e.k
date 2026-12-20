import std;
import industry_vibration from "..";

fn main() {
    let amps: const i64[5] = [2, 10, 20, 5, 1];
    let r = industry_vibration::band_energy(amps[..], 1, 2);
    assert(r.ok && r.energy == 500 && r.peak_bin == 2 && r.severity == 1);

    let bad = industry_vibration::band_energy(amps[..], 3, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_vibration::vibration_diagnostic(bad.rc) == "invalid_frequency_band_bounds");

    let low = industry_vibration::band_energy(amps[..], 0, 0);
    assert(low.ok && low.energy == 4 && low.severity == 0);
    assert(industry_vibration::vibration_diagnostic(0) == "ok");
    print("E2E OK");
}
