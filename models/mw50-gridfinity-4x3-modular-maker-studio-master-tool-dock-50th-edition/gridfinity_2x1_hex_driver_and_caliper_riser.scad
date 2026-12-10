// MW50 Part 2: Gridfinity 2x1 Hex Driver & Caliper Riser
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 36.0;
module mw50_driver_riser() {
    difference() {
        union() {
            cube([lx, 20.0, 26.0]);
            translate([0, 20.0, 0]) cube([lx, 22.0, h]);
        }
        for (c = [0:3]) {
            translate([15.0 + c*18.0, 31.0, 8.0]) cylinder(r=5.2, h=30, $fn=32);
        }
        translate([8.0, 5.0, 9.0]) cube([68.0, 10.0, 20.0]);
    }
}
mw50_driver_riser();
