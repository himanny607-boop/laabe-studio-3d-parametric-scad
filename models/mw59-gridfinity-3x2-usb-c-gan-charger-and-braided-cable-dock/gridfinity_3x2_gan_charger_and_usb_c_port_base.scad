// MW59 Part 1: Gridfinity 3x2 USB-C GaN Charger & Cooling Rib Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 126.0; ly = 84.0; h = 36.0; wall = 4.0; tol = 0.2;
module mw59_gan_charger_base() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 11.0, 10.0]) cube([78.0, 62.0, 28.0]);
        translate([82.0, 20.0, 16.0]) cube([38.0, 44.0, 22.0]);
        translate([94.0, 14.0, 20.0]) cube([34.0, 12.0, 18.0]);
        translate([94.0, 58.0, 20.0]) cube([34.0, 12.0, 18.0]);
    }
    for (ry = [22.0, 35.0, 48.0, 61.0]) {
        translate([12.0, ry - 1.4, 10.0]) cube([70.0, 2.8, 3.2]);
    }
}
mw59_gan_charger_base();
