// MW44 Part 2: Gridfinity 3x2 Stackable Travel Dust Lid Cover
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 126.0; ly = 84.0; lid_h = 14.0;
module mw44_dust_lid() {
    difference() {
        cube([lx, ly, lid_h]);
        translate([6, 6, 9]) cube([lx-12, ly-12, 6]);
    }
}
mw44_dust_lid();
