// MW58 Part 1: Gridfinity 2x2 Fountain Pen Rest & 4x 5ml Ink Sample Vial Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 34.0;
module mw58_fountain_pen_vial_tray() {
    difference() {
        cube([lx, ly, h]);
        translate([42.0, 18.0, 34.0]) rotate([0, 90, 0]) cylinder(r=6.8, h=70.0, center=true, $fn=36);
        translate([42.0, 34.0, 34.0]) rotate([0, 90, 0]) cylinder(r=6.8, h=70.0, center=true, $fn=36);
        for (cx = [16.5, 34.5, 52.5, 70.5]) {
            translate([cx, 62.0, 10.0]) cylinder(r=8.2, h=26.0, $fn=40);
        }
        translate([10.0, 44.5, 24.0]) cube([64.0, 5.0, 12.0]);
    }
}
mw58_fountain_pen_vial_tray();
