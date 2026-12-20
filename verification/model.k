import std;
import datafile_sas from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pgs: const i64[2] = [1000, 4096];
    let ns:  const i64[2] = [0, 3];
    let c1s: const i64[4] = [0, 5, -999999, 10];
    for pi in 0..2 {
        for ni in 0..2 {
            for ci in 0..4 {
                let cs: const i64[3] = [0, c1s[ci], 20];
                let exp = pgs[pi] == 4096 && ns[ni] > 0;
                let r = datafile_sas::read_dataset(pgs[pi], cs[..], ns[ni]);
                let wmiss = if c1s[ci] == -999999 { 1 } else { 0 };
                let post = if exp { r.rc == 0 && r.missing_cells == wmiss && r.valid_cells == 3 - wmiss } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
