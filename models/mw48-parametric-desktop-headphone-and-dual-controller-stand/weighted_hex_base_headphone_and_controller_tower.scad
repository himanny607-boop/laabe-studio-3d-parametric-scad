// MW48 Part 1: Weighted Desktop Base with Mortise Socket & USB-C Channel
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 140.0; ly = 120.0; h = 26.0;
module mw48_weighted_base() {
    difference() {
        cube([lx, ly, h]);
        translate([52.0, 42.0, 7.0]) cube([36.0, 28.0, 21.0]);
        translate([22.0, 13.0, 13.0]) cube([96.0, 20.0, 15.0]);
        translate([64.0, 70.0, 14.0]) cube([12.0, 52.0, 14.0]);
        translate([28.0, 62.0, 9.0]) cylinder(r=11.0, h=19.0, $fn=48);
        translate([112.0, 62.0, 9.0]) cylinder(r=11.0, h=19.0, $fn=48);
    }
}
mw48_weighted_base();
