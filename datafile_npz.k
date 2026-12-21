namespace datafile_npz;

import std;
import .internal.datafile_npz_core;

struct NpzArray {
    ok:            bool = false,
    rc:            i64  = 0,
    major:         i64  = 0,
    minor:         i64  = 0,
    payload_bytes: i64  = 0,
    last_offset:   i64  = 0,
}

inline fn npz_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_npy_header"; }
    if rc == 2 { return "invalid_numpy_magic"; }
    if rc == 3 { return "unsupported_npy_version"; }
    return "truncated_npy_descriptor_or_data";
}

inline fn load_arrays(buf: const u8[:]) -> NpzArray {
    // [0..6]=\x93NUMPY, [6]=major(1..3), [7]=minor(0), [8..10]=hdr_len LE
    if buf.len < 10 {
        return NpzArray { ok: false, rc: 1, last_offset: buf.len, .. };
    }
    if !datafile_npz_core::has_npy_magic(buf) {
        return NpzArray { ok: false, rc: 2, last_offset: 0, .. };
    }
    let maj = buf[6] as i64;
    let min = buf[7] as i64;
    if maj < 1 || maj > 3 || min != 0 {
        return NpzArray { ok: false, rc: 3, last_offset: 6, .. };
    }
    let hdr_len = (buf[8] as i64) + (buf[9] as i64) * 256;
    if buf.len < 10 + hdr_len {
        return NpzArray { ok: false, rc: 4, last_offset: 10, .. };
    }
    return NpzArray { ok: true, rc: 0, major: maj, minor: min, payload_bytes: buf.len - 10 - hdr_len, last_offset: buf.len };
}
