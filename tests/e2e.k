import std;
import datafile_npz from "..";

fn main() {
    let b: const u8[16] = [147, 78, 85, 77, 80, 89, 1, 0, 2, 0, 123, 125, 1, 2, 3, 4];
    let r = datafile_npz::load_arrays(b[..]);
    assert(r.ok && r.major == 1 && r.payload_bytes == 4);

    let trunc: const u8[11] = [147, 78, 85, 77, 80, 89, 1, 0, 4, 0, 123];
    let rt = datafile_npz::load_arrays(trunc[..]);
    assert(!rt.ok && rt.rc == 4 && rt.last_offset == 10);
    assert(datafile_npz::npz_diagnostic(rt.rc) == "truncated_npy_descriptor_or_data");

    let short_n: const u8[4] = [147, 78, 85, 77];
    let b1 = datafile_npz::load_arrays(short_n[..]);
    assert(!b1.ok && b1.rc == 1);
    let bad_m: const u8[10] = [0, 78, 85, 77, 80, 89, 1, 0, 0, 0];
    let b2 = datafile_npz::load_arrays(bad_m[..]);
    assert(!b2.ok && b2.rc == 2);
    let bad_v: const u8[10] = [147, 78, 85, 77, 80, 89, 9, 0, 0, 0];
    let b3 = datafile_npz::load_arrays(bad_v[..]);
    assert(!b3.ok && b3.rc == 3);
    assert(datafile_npz::npz_diagnostic(0) == "ok");
    assert(datafile_npz::npz_diagnostic(1) == "truncated_npy_header");
    assert(datafile_npz::npz_diagnostic(2) == "invalid_numpy_magic");
    assert(datafile_npz::npz_diagnostic(3) == "unsupported_npy_version");
    print("E2E OK");
}
