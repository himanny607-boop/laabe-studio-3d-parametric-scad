// MW57 Part 1: Parametric Desk Clamp Dual Headset Saddle Hanger
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 96.0; ly = 64.0; h = 44.0;
module mw57_dual_headset_hanger() {
    difference() {
        cube([lx, ly, h]);
        translate([26.0, 32.0, 44.0]) rotate([90, 0, 0]) cylinder(r=17.5, h=42.0, center=true, $fn=48);
        translate([70.0, 32.0, 44.0]) rotate([90, 0, 0]) cylinder(r=17.5, h=42.0, center=true, $fn=48);
        translate([42.0, 14.0, 28.0]) cube([12.0, 36.0, 18.0]);
        translate([48.0, 32.0, 16.0]) cylinder(r=5.2, h=30.0, $fn=36);
    }
}
mw57_dual_headset_hanger();
