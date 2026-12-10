// MW44 Part 1: Gridfinity 3x2 USB Drive, SD & MicroSD Vault Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
grid_x = 3; grid_y = 2; pitch = 42.0; total_h = 24.0;
module mw44_vault_base() {
    difference() {
        cube([grid_x*pitch, grid_y*pitch, total_h]);
        for (c=[0:5]) translate([10+c*18, 10, 10]) cube([13.5, 6.5, 16]);
        for (c=[0:3]) translate([10+c*26.5, 24.5, 12]) cube([10.5, 5.3, 14]);
        for (r=[0:3]) {
            translate([10, 38+r*9.5, 9.5]) cube([25.5, 3.6, 16]);
            translate([42, 38+r*9.5, 9.5]) cube([25.5, 3.6, 16]);
        }
        for (r=[0:5]) {
            translate([76, 37+r*6.8, 13.5]) cube([13.0, 2.6, 12]);
            translate([96, 37+r*6.8, 13.5]) cube([13.0, 2.6, 12]);
        }
    }
}
mw44_vault_base();
