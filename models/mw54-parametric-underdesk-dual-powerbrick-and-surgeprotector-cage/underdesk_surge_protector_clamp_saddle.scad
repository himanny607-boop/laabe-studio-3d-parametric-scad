// MW54 Part 2: Under-Desk Surge Protector Clamp Saddle
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 132.0; ly = 68.0; h = 42.0;
module mw54_surge_protector_saddle() {
    difference() {
        cube([lx, ly, h]);
        translate([-1.0, -1.0, 12.0]) cube([17.0, 70.0, 32.0]);
        translate([116.0, -1.0, 12.0]) cube([17.0, 70.0, 32.0]);
        translate([22.0, 8.0, 9.0]) cube([88.0, 52.0, 36.0]);
        translate([42.0, -1.0, 18.0]) cube([48.0, 70.0, 26.0]);
        for (mx = [8.0, 124.0]) for (my = [18.0, 50.0])
            translate([mx, my, 4.5]) cylinder(r=3.4, h=10.0, $fn=28);
    }
}
mw54_surge_protector_saddle();
