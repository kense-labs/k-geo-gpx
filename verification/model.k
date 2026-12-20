import std;
import geo_gpx from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "<gpx><trkpt lat=\"0.0\" lon=\"0.0\"/></gpx>",
        "<gpx><trkpt lat=\"90.0\" lon=\"180.0\"/></gpx>",
        "<gpx><trkpt lat=\"-90.0\" lon=\"-180.0\"/></gpx>",
        "<gpx><trkpt lat=\"10.5\" lon=\"20.25\"/><trkpt lat=\"11.0\" lon=\"21.0\"/></gpx>",
        "<gpx><trkpt lat=\"45.0\" lon=\"179.5\"/></gpx>",
        "<gpx><trkpt lat=\"-45.0\" lon=\"-179.5\"/></gpx>",
        "<gpx><trkpt lat=\"0.0\" lon=\"-181.0\"/></gpx>",
        "<gpx><trkpt lat=\"0.0\" lon=\"181.0\"/></gpx>",
        "<gpx><trkpt lat=\"91.0\" lon=\"0.0\"/></gpx>",
        "<gpx><trkpt lat=\"-91.0\" lon=\"0.0\"/></gpx>",
        "<xml><trkpt lat=\"0.0\" lon=\"0.0\"/></xml>",
        "<gpx></gpx>",
        "<gpx><trkpt lat=\"bad\" lon=\"0.0\"/></gpx>",
        "<gpx><trkpt lat=\"0.0\"/></gpx>",
        "<gpx><trkpt lat=\"-0.5\" lon=\"0.5\"/></gpx>",
        "<gpx><trkpt lat=\"85.05\" lon=\"-122.41\"/></gpx>",
    ];
    let exps: const bool[16] = [
        true, true, true, true, true, true,
        false, false, false, false, false, false, false, false,
        true, true,
    ];
    for i in 0..16 {
        let r = geo_gpx::read_track(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.point_count >= 1 } else { r.rc > 0 && r.point_count == 0 };
        law(i, exps[i], r.ok, post);
    }
}
