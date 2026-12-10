// MW57 Part 3: Clamp Swivel Pad & 3-Slot USB-C Cable Comb Clip
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 68.0; ly = 44.0; h = 20.0;
module mw57_cable_comb_clip() {
    difference() {
        cube([lx, ly, h]);
        for (cx = [16.0, 34.0, 52.0]) {
            translate([cx - 3.6, 5.0, 8.5]) cube([7.2, 19.0, 13.5]);
            translate([cx, 24.0, 8.5]) cylinder(r=4.6, h=13.5, $fn=32);
        }
        translate([34.0, 35.0, 11.5]) cylinder(r=7.5, h=10.5, $fn=36);
    }
}
mw57_cable_comb_clip();
