// MW87 Part 3: Dual USB4 Cable Retention & Exhaust Airflow Baffle
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
baf_w = 132.0; baf_d = 46.0; baf_h = 18.0;

module usb4_retention_baffle() {
    difference() {
        cube([baf_w, baf_d, baf_h]);
        translate([10.0, 8.0, 10.0]) cube([112.0, 30.0, baf_h]);
        for (cx = [34.0, 98.0])
            translate([cx - 6.5, 24.0, 7.0]) cube([13.0, 24.0, baf_h]);
    }
    for (rx = [10.0:22.0:115.0])
        translate([rx, 8.0, 10.0]) cube([10.0, 30.0, 7.0]);
}
usb4_retention_baffle();
