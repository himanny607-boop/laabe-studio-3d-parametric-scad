// MW22 5-Minute Tolerance Test Strip (4.10 - 4.50 mm bit holes + 0.20/0.25/0.30 mm tray steps)
difference() {
    cube([76, 24, 8]);
    for (i = [0:4]) {
        translate([10 + i * 12, 12, 2.2])
            cylinder(h = 7, d = 4.10 + i * 0.10, $fn = 24);
    }
}
