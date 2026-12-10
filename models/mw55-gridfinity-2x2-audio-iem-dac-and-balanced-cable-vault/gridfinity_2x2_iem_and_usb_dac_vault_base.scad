// MW55 Part 1: Gridfinity 2x2 Audio IEM & USB DAC Vault Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 32.0;
module mw55_iem_dac_vault_base() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 44.0, 10.0]) cube([30.0, 32.0, 24.0]);
        translate([46.0, 44.0, 10.0]) cube([30.0, 32.0, 24.0]);
        translate([8.0, 10.0, 11.0]) cube([48.0, 26.0, 23.0]);
        translate([68.0, 28.0, 9.0]) cylinder(r=6.0, h=25.0, $fn=36);
        translate([68.0, 14.0, 11.0]) cylinder(r=5.0, h=23.0, $fn=36);
    }
}
mw55_iem_dac_vault_base();
