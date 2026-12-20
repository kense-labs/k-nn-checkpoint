import std;
import nn_checkpoint from "..";

fn main() {
    let ckpt = [10, -20, 30, 40];
    let good_sum = nn_checkpoint::compute_checksum(ckpt[..], 1);
    var dst = [0, 0, 0, 0];
    let r = nn_checkpoint::restore_weights(ckpt[..], dst[..], 1, good_sum);
    assert(r.ok && r.restored == 4 && dst[1] == -20 && dst[3] == 40);

    var dst2 = [9, 9, 9, 9];
    let bad = nn_checkpoint::restore_weights(ckpt[..], dst2[..], 1, good_sum + 1);
    assert(!bad.ok && bad.rc == 2 && dst2[0] == 9);
    assert(nn_checkpoint::checkpoint_diagnostic(bad.rc) == "checkpoint checksum mismatch: weights untouched");

    let b1 = nn_checkpoint::restore_weights(ckpt[..], dst[..], 2, good_sum);
    assert(!b1.ok && b1.rc == 1);
    assert(nn_checkpoint::checkpoint_diagnostic(0) == "ok");
    assert(nn_checkpoint::checkpoint_diagnostic(1) == "unsupported checkpoint version or length mismatch");
    print("E2E OK");
}
