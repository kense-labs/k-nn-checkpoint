namespace nn_checkpoint_core;

import std;

inline fn weights_checksum(w: const i64[:], version: i64) -> i64 {
    var h: i64 = (216613626 ^ version) * 16777619;
    h = h & 2147483647;
    for i in 0..w.len {
        h = ((h ^ w[i]) * 16777619) & 2147483647;
    }
    return h;
}
