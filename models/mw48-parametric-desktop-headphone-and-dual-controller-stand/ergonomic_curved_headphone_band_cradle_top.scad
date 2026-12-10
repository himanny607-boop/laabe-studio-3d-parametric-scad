// MW48 Part 2: Ergonomic Curved Headphone Band Cradle Saddle
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 110.0; ly = 48.0; h = 36.0;
module mw48_headband_saddle() {
    intersection() {
        cube([lx, ly, h]);
        translate([lx/2, 0, -40]) rotate([-90, 0, 0]) cylinder(r=76, h=ly, $fn=96);
    }
}
mw48_headband_saddle();
