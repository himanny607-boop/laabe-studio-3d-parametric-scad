// MW18 5-Minute Tolerance Test Strip (0.15 / 0.20 / 0.25 mm)
strip_len = 68;
strip_w   = 22;
strip_h   = 7;

difference() {
    cube([strip_len, strip_w, strip_h]);
    for (i = [0:2]) {
        tol = 0.15 + i * 0.05;
        translate([14 + i * 20 - (6 + tol), 4.5, 3.4])
            cube([(6 + tol) * 2, 13, 4.0]);
    }
}
