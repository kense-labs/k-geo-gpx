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
    print("E2E OK");
}
