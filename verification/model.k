import std;
import industry_vibration from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let amps: const i64[4] = [3, 4, 10, 20];
    var idx: i64 = 0;
    for lo in 0..4 {
        for hi in 0..4 {
            let exp = lo <= hi;
            let r = industry_vibration::band_energy(amps[..], lo, hi);
            var we: i64 = 0;
            if exp {
                for k in lo..(hi + 1) { we += amps[k] * amps[k]; }
            }
            let post = if exp { r.rc == 0 && r.energy == we && r.peak_bin >= lo && r.peak_bin <= hi } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
