// MW30 5-Minute Tolerance Calibration Strip (Nozzle Bore & Magnet Fit)
strip_w = 84.0; strip_d = 24.0; strip_h = 10.5;
difference() {
    cube([strip_w, strip_d, strip_h]);
    for (i = [0:3])
        translate([6 + i*18.4, 4.5, strip_h - (4.2 + i*0.9)]) cube([14.4, 15.0, 8.5]);
}
