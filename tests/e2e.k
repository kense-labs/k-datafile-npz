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
    print("E2E OK");
}
