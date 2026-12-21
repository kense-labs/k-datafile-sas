namespace datafile_sas;

import std;
import .internal.datafile_sas_core;

struct SasSummary {
    ok:            bool = false,
    rc:            i64  = 0,
    valid_cells:   i64  = 0,
    missing_cells: i64  = 0,
    valid_sum:     i64  = 0,
}

inline fn sas_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_sas_page_size"; }
    return "empty_or_invalid_sas_table";
}

inline fn read_dataset(page_size: i64, cells: const i64[:], n: i64) -> SasSummary {
    if !datafile_sas_core::valid_sas_page(page_size) {
        return SasSummary { ok: false, rc: 1, .. };
    }
    if n <= 0 || n > cells.len {
        return SasSummary { ok: false, rc: 2, .. };
    }
    var valid:   i64 = 0;
    var missing: i64 = 0;
    var sum:     i64 = 0;
    for i in 0..n {
        if cells[i] == -999999 { missing += 1; }
        else { valid += 1; sum += cells[i]; }
    }
    return SasSummary { ok: true, rc: 0, valid_cells: valid, missing_cells: missing, valid_sum: sum };
}
