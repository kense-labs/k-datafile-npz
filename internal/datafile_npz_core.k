namespace datafile_npz_core;

import std;

inline fn has_npy_magic(b: const u8[:]) -> bool {
    if b.len < 6 { return false; }
    return b[0] == 147 && b[1] == 78 && b[2] == 85 && b[3] == 77 && b[4] == 80 && b[5] == 89;
}
