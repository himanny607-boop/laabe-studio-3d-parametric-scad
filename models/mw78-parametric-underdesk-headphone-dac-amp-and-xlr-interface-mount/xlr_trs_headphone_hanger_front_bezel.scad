// MW78 Part 3: Front Headphone Yoke & 6.35mm/4.4mm Adapter Bezel
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
bezel_w = 128.0; bezel_d = 52.0; bezel_h = 26.0;

module headphone_front_bezel() {
    difference() {
        cube([bezel_w, bezel_d, bezel_h]);
        translate([22.0, 8.0, 12.0]) cube([84.0, 26.0, bezel_h]);
        translate([14.0, 38.0, 8.0]) cylinder(h = bezel_h, r = 5.6, $fn = 36);
        translate([114.0, 38.0, 8.0]) cylinder(h = bezel_h, r = 5.6, $fn = 36);
    }
}
headphone_front_bezel();
