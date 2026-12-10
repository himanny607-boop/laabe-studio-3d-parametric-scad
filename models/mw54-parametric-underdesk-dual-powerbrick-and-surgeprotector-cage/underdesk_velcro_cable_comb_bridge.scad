// MW54 Part 3: 6-Channel Under-Desk Velcro Cable Comb Bridge
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 120.0; ly = 36.0; h = 22.0;
module mw54_cable_comb_bridge() {
    difference() {
        cube([lx, ly, h]);
        for (cx = [14.0, 31.0, 48.0, 65.0, 82.0, 99.0])
            translate([cx, 5.0, 8.0]) cube([8.5, 26.0, 16.0]);
        for (mx = [6.5, 113.5])
            translate([mx, 18.0, 6.0]) cylinder(r=3.0, h=18.0, $fn=24);
    }
}
mw54_cable_comb_bridge();
