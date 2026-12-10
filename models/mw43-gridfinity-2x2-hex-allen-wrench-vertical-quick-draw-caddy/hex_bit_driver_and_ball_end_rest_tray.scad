// MW43 Part 3: Gridfinity 2x1 1/4-Inch Hex Bit & Ball-End Rest Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 84.0; d = 42.0; h = 24.0;
module mw43_bit_dock() {
    difference() {
        cube([w, d, h]);
        for (i=[0:5]) translate([11+i*12.4, 30, 9.5]) cylinder(d=8.8, h=16, $fn=6);
        translate([7, 6, 10.5]) cube([70, 14, 15]);
    }
}
mw43_bit_dock();
