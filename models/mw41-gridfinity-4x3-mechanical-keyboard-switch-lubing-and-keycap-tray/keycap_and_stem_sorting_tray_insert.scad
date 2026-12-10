// MW41 Part 2: Gridfinity 4x3 Scooped Keycap & Stem Sorting Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 168.0; d = 126.0; h = 28.0;
module mw41_keycap_tray() {
    difference() {
        cube([w, d, h]);
        for (r=[0:1], c=[0:2])
            translate([8.5+c*52, 8.5+r*56, 10]) cube([47, 51, 20]);
    }
}
mw41_keycap_tray();
