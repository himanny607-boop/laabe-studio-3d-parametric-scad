// MW56 Part 1: Gridfinity 3x2 ActionCam & 3-Battery Vault Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 126.0; ly = 84.0; h = 38.0;
module mw56_actioncam_vault_base() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 18.0, 11.0]) cube([76.0, 56.0, 29.0]);
        translate([36.0, 8.0, 22.0]) cube([20.0, 14.0, 18.0]);
        translate([91.0, 10.0, 10.0]) cube([27.0, 17.0, 30.0]);
        translate([91.0, 33.0, 10.0]) cube([27.0, 17.0, 30.0]);
        translate([91.0, 56.0, 10.0]) cube([27.0, 17.0, 30.0]);
        translate([8.0, 6.0, 24.0]) cube([24.0, 8.0, 16.0]);
    }
}
mw56_actioncam_vault_base();
