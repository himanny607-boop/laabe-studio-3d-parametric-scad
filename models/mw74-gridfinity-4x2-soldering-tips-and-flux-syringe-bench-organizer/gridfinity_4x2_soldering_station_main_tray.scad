// MW74 Part 1: Gridfinity 4x2 Soldering Tips & Flux Syringe Main Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
tray_w = 168.0; tray_d = 84.0; tray_h = 30.0;
tip_hole_d = 10.4; tip_hole_depth = 20.0;

module soldering_main_tray() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        for (row = [0:1], col = [0:4]) {
            translate([16 + col*15, 20 + row*22, tray_h - tip_hole_depth])
                cylinder(d=tip_hole_d, h=tip_hole_depth + 1, $fn=32);
        }
        translate([92, 21, tray_h - 3]) rotate([0, 90, 0]) cylinder(r=10.5, h=68, $fn=36);
        translate([92, 45, tray_h - 3]) rotate([0, 90, 0]) cylinder(r=10.5, h=68, $fn=36);
        translate([32, 67, tray_h - 16]) cylinder(r=13.0, h=17, $fn=40);
        translate([54, 58, tray_h - 17]) cube([106, 19, 18]);
    }
}
soldering_main_tray();
