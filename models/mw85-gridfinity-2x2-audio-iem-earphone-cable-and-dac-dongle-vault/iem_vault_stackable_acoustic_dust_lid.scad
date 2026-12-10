// MW85 Part 3: IEM Vault Stackable Acoustic Dust Lid
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
lw = 84.0; ld = 84.0; lh = 15.0;

module iem_dust_lid() {
    difference() {
        cube([lw, ld, lh]);
        translate([6.5, 6.5, 10.5]) cube([71.0, 71.0, 6.0]);
    }
    translate([42.0, 42.0, 10.5]) cylinder(h=1.6, r=24.0, $fn=48);
}
iem_dust_lid();
