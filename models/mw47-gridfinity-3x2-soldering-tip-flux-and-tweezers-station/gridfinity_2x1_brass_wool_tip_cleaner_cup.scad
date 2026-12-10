// MW47 Part 2: Gridfinity 2x1 Brass Wool Tip Cleaner Cup & Solder Wick Bay
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 32.0;
module mw47_brass_cup() {
    difference() {
        cube([lx, ly, h]);
        translate([26.0, 21.0, 5.0]) cylinder(r=16.2, h=29.0, $fn=64);
        translate([49.0, 7.0, 11.0]) cube([28.0, 28.0, 23.0]);
    }
}
mw47_brass_cup();
