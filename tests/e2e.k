import std;
import geo_gpx from "..";

fn main() {
    let gpx = "<gpx><trk><trkseg><trkpt lat=\"31.23\" lon=\"121.47\"/><trkpt lat=\"31.25\" lon=\"121.50\"/></trkseg></trk></gpx>";
    let r = geo_gpx::read_track(gpx);
    assert(r.ok && r.point_count == 2 && r.last_lat_e2 == 3125 && r.last_lon_e2 == 12150);

    let bad = geo_gpx::read_track("<gpx><trkpt lat=\"0.0\" lon=\"-181.0\"/></gpx>");
    assert(!bad.ok && bad.rc == 3);
    assert(geo_gpx::gpx_diagnostic(bad.rc) == "wgs84_out_of_range");

    let eq = geo_gpx::read_track("<gpx><trkpt lat=\"-90.0\" lon=\"180.0\"/></gpx>");
    assert(eq.ok && eq.point_count == 1 && eq.last_lat_e2 == -9000);

    let b1 = geo_gpx::read_track("<xml/>");
    assert(!b1.ok && b1.rc == 1);
    let b4 = geo_gpx::read_track("<gpx></gpx>");
    assert(!b4.ok && b4.rc == 4);
    assert(geo_gpx::gpx_diagnostic(0) == "ok");
    assert(geo_gpx::gpx_diagnostic(1) == "missing_gpx_root");
    assert(geo_gpx::gpx_diagnostic(4) == "empty_gpx_track");
    print("E2E OK");
}
