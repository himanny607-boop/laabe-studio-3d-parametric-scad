// MW48 Part 3: Dual Gamepad Angled Wing Cradle Bracket (DualSense/Xbox/Pro)
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 148.0; ly = 68.0; h = 34.0;
module mw48_dual_gamepad_cradle() {
    difference() {
        cube([lx, ly, h]);
        translate([14.0, 12.0, 11.0]) cube([50.0, 44.0, 25.0]);
        translate([84.0, 12.0, 11.0]) cube([50.0, 44.0, 25.0]);
        translate([69.0, 24.0, 18.0]) cube([10.0, 20.0, 18.0]);
    }
}
mw48_dual_gamepad_cradle();
