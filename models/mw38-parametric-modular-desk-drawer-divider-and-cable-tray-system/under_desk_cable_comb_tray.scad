// MW38: 6-Channel Under-Desk / Rear-Drawer Cable Comb Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 160.0; d = 54.0; h = 32.0;
difference() {
    cube([w, d, h]);
    translate([6.0, 24.0, 8.0]) cube([148.0, 24.0, 25.0]);
    for (k = [0:5])
        translate([11.5 + k*25.6, -1.0, 9.0]) cube([9.0, 27.0, 24.0]);
}
