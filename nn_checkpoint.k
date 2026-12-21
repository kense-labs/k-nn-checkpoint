namespace nn_checkpoint;

import std;
import .internal.nn_checkpoint_core;

struct RestoreStatus {
    ok:       bool = false,
    rc:       i64  = 0,
    restored: i64  = 0,
    checksum: i64  = 0,
}

inline fn checkpoint_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported checkpoint version or length mismatch"; }
    return "checkpoint checksum mismatch: weights untouched";
}

inline fn compute_checksum(w: const i64[:], version: i64) -> i64 {
    return nn_checkpoint_core::weights_checksum(w, version);
}

inline fn restore_weights(src: const i64[:], dst: i64[:], version: i64, expected_checksum: i64) -> RestoreStatus {
    if version != 1 || src.len < 1 || src.len != dst.len {
        return RestoreStatus { ok: false, rc: 1, .. };
    }
    let calc_sum = nn_checkpoint_core::weights_checksum(src, version);
    if calc_sum != expected_checksum {
        return RestoreStatus { ok: false, rc: 2, checksum: calc_sum, .. };
    }
    for i in 0..src.len { dst[i] = src[i]; }
    return RestoreStatus { ok: true, rc: 0, restored: src.len, checksum: calc_sum };
}
