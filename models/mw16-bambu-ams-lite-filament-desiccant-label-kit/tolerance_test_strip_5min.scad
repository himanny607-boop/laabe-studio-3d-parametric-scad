// MW16 5-Minute Tolerance Calibration Strip (0.15 / 0.20 / 0.25 mm)
// Laabe Studio | https://laabe-studio.pages.dev/tools/
strip_w = 66.0;
strip_d = 22.0;
strip_h = 7.0;
clearances = [0.15, 0.20, 0.25];

difference() {
    cube([strip_w, strip_d, strip_h]);
    for (i = [0 : 2]) {
        sw = 6.0 + clearances[i];
        translate([5 + i * 20, (strip_d - sw) / 2, 2.4])
            cube([16, sw, strip_h]);
    }
}
