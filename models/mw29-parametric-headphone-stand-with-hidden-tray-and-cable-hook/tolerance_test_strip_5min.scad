// MW29 5-Minute Tolerance Calibration Strip (Socket & Hook Clearance)
strip_w = 86.0; strip_d = 26.0; strip_h = 11.0;
difference() {
    cube([strip_w, strip_d, strip_h]);
    for (i = [0:3])
        translate([6 + i*18.9, 5.0, strip_h - (4.5 + i*1.0)]) cube([14.9, 16.0, 9.0]);
}
