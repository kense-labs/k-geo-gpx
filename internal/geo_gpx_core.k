namespace geo_gpx_core;

import std;

inline fn find_tag(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            let k = i + j; if k < 0 || k >= hay.len || hay[k] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

inline fn parse_attr_e2(s: const u8[:], pos: i64) -> i64, bool {
    var p = pos;
    if p < 0 || p >= s.len { return 0, false; }
    var neg = false;
    if s[p] == 45 { neg = true; p += 1; }
    if p >= s.len || s[p] < 48 || s[p] > 57 { return 0, false; }
    var whole: i64 = 0;
    while p < s.len && s[p] >= 48 && s[p] <= 57 {
        whole = whole * 10 + (s[p] as i64 - 48);
        p += 1;
    }
    var frac: i64 = 0;
    var sc:   i64 = 100;
    if p < s.len && s[p] == 46 {
        p += 1;
        while p < s.len && s[p] >= 48 && s[p] <= 57 {
            if sc >= 10 {
                sc = sc / 10;
                frac += (s[p] as i64 - 48) * sc;
            }
            p += 1;
        }
    }
    let val = whole * 100 + frac;
    return if neg { -val } else { val }, true;
}
