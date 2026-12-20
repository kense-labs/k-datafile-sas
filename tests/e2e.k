import std;
import datafile_sas from "..";

fn main() {
    let cs: const i64[3] = [10, -999999, 0];
    let r = datafile_sas::read_dataset(65536, cs[..], 3);
    assert(r.ok && r.valid_cells == 2 && r.missing_cells == 1 && r.valid_sum == 10);

    let bad = datafile_sas::read_dataset(1000, cs[..], 3);
    assert(!bad.ok && bad.rc == 1);
    assert(datafile_sas::sas_diagnostic(bad.rc) == "invalid_sas_page_size");

    let b2 = datafile_sas::read_dataset(65536, cs[..], 0);
    assert(!b2.ok && b2.rc == 2);
    assert(datafile_sas::sas_diagnostic(0) == "ok");
    assert(datafile_sas::sas_diagnostic(2) == "empty_or_invalid_sas_table");
    print("E2E OK");
}
