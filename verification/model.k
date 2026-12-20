import std;
import datafile_npz from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let majs:  const u8[2] = [1, 4];
    let hlens: const u8[4] = [0, 2, 6, 8];
    let m0s:   const u8[2] = [147, 0];
    for mi in 0..2 {
        for hi in 0..4 {
            for zi in 0..2 {
                let b: const u8[16] = [m0s[zi], 78, 85, 77, 80, 89, majs[mi], 0, hlens[hi], 0, 0, 0, 0, 0, 0, 0];
                let exp = m0s[zi] == 147 && majs[mi] == 1 && (hlens[hi] as i64) <= 6;
                let r = datafile_npz::load_arrays(b[..]);
                let post = if exp { r.rc == 0 && r.payload_bytes == 6 - (hlens[hi] as i64) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
