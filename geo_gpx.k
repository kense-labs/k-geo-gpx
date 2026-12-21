namespace geo_gpx;

import std;
import .internal.geo_gpx_core;

struct TrackSummary {
    ok:          bool = false,
    rc:          i64  = 0,
    point_count: i64  = 0,
    last_lat_e2: i64  = 0,
    last_lon_e2: i64  = 0,
}

inline fn gpx_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_gpx_root"; }
    if rc == 2 { return "malformed_trkpt_attributes"; }
    if rc == 3 { return "wgs84_out_of_range"; }
    return "empty_gpx_track";
}

inline fn read_track(xml: const u8[:]) -> TrackSummary {
    if geo_gpx_core::find_tag(xml, 0, "<gpx") < 0 {
        return TrackSummary { ok: false, rc: 1, .. };
    }
    var pos:   i64 = 0;
    var count: i64 = 0;
    var llat:  i64 = 0;
    var llon:  i64 = 0;
    while pos < xml.len {
        let tp = geo_gpx_core::find_tag(xml, pos, "<trkpt");
        if tp < 0 { break; }
        let lat_k = geo_gpx_core::find_tag(xml, tp, "lat=\"");
        let lon_k = geo_gpx_core::find_tag(xml, tp, "lon=\"");
        if lat_k < 0 || lon_k < 0 { return TrackSummary { ok: false, rc: 2, .. }; }
        let lat, ok1 = geo_gpx_core::parse_attr_e2(xml, lat_k + 5);
        let lon, ok2 = geo_gpx_core::parse_attr_e2(xml, lon_k + 5);
        if !ok1 || !ok2 { return TrackSummary { ok: false, rc: 2, .. }; }
        if lat < -9000 || lat > 9000 || lon < -18000 || lon > 18000 {
            return TrackSummary { ok: false, rc: 3, .. };
        }
        llat = lat;
        llon = lon;
        count += 1;
        pos = lon_k + 5;
    }
    if count == 0 {
        return TrackSummary { ok: false, rc: 4, .. };
    }
    return TrackSummary { ok: true, rc: 0, point_count: count, last_lat_e2: llat, last_lon_e2: llon };
}
