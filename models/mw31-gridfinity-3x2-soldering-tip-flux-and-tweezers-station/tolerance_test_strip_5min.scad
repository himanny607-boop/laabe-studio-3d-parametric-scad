// MW31 5-Minute Tolerance Calibration Strip (Soldering Tip & Magnet Bore)
strip_w = 84.0; strip_d = 24.0; strip_h = 10.5;
difference() {
    cube([strip_w, strip_d, strip_h]);
    for (i = [0:3])
        translate([11.5 + i*20.0, 12.0, 3.0]) cylinder(h=9.0, r=4.2 + i*0.35, $fn=32);
}
