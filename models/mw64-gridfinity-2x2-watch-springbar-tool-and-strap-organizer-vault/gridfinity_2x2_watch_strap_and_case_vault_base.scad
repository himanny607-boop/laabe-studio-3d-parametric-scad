// MW64 Part 1: Gridfinity 2x2 Watch Case & Dual Strap Vault Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 36.0; tol = 0.2;
module mw64_watch_vault_base() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 8.0, 10.0]) cube([36.0, 68.0, 28.0]);
        translate([50.0, 8.0, 10.0]) cube([11.5, 68.0, 28.0]);
        translate([65.0, 8.0, 10.0]) cube([11.5, 68.0, 28.0]);
    }
    translate([14.0, 30.0, 10.0]) cube([24.0, 24.0, 8.0]);
}
mw64_watch_vault_base();
