// MW28 5-Minute Tolerance Calibration Strip (0.15 / 0.20 / 0.25 / 0.30 mm)
strip_w = 88.0; strip_d = 26.0; strip_h = 11.0;
difference() {
    cube([strip_w, strip_d, strip_h]);
    for (i = [0:3])
        translate([6 + i*19.4, 5.0, strip_h - (4.5 + i*1.0)]) cube([15.4, 16.0, 9.0]);
}
