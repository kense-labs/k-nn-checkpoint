import std;
import nn_checkpoint from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let src = [3, 7, 11];
    let valid_sum = nn_checkpoint::compute_checksum(src[..], 1);
    for ver in 0..3 {
        for sum_ok in 0..2 {
            var dst = [1, 1, 1];
            let cs = if sum_ok == 1 { valid_sum } else { valid_sum + 7 };
            let res = nn_checkpoint::restore_weights(src[..], dst[..], ver, cs);
            let expected = ver == 1 && sum_ok == 1;
            let post = if expected {
                res.rc == 0 && dst[0] == 3 && dst[2] == 11
            } else {
                res.rc > 0 && dst[0] == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
