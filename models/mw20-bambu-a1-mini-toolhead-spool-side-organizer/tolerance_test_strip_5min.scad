// MW20 5-Minute Tolerance Test Strip (0.15 / 0.20 / 0.25 / 0.30 / 0.35 mm stepped gauge)
strip_len = 72;
strip_w = 24;
strip_h = 7.2;
difference() {
    cube([strip_len, strip_w, strip_h]);
    for (i = [0:4]) {
        translate([6 + i * 13.5, 4.5, 2.2 + i * 0.4])
            cube([9, 15, strip_h]);
    }
}
