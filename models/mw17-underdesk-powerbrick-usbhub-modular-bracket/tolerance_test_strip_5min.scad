// MW17 5-Minute Cable Clip & M4 Countersink Tolerance Strip
// Laabe Studio | https://laabe-studio.pages.dev/tools/
strip_w = 72.0;
strip_d = 22.0;
strip_h = 8.0;
cable_sizes = [4.0, 5.0, 6.0];
$fn = 40;

difference() {
    cube([strip_w, strip_d, strip_h]);
    for (i = [0 : 2]) {
        cw = cable_sizes[i];
        translate([8 + i * 16, (strip_d - cw) / 2, 2.5])
            cube([12, cw, strip_h]);
    }
    translate([62, strip_d / 2, 2.2]) cylinder(d=9.2, h=strip_h);
}
