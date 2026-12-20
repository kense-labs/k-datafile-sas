namespace datafile_sas_core;

import std;

fn valid_sas_page(p: i64) -> bool {
    return p >= 4096 && (p % 4096) == 0;
}
