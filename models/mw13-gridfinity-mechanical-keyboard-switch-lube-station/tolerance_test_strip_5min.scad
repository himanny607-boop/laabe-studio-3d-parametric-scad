// ============================================================================
// MW13 Plate 2: 5-Minute MX Switch Socket Tolerance Calibration Strip
// Brand: Laabe Studio (QuanTong Master Inc)
// Print Time: ~5 minutes | Filament: ~4.6g | Supports: NONE
// ============================================================================

strip_w = 86.0;
strip_d = 24.0;
strip_h = 9.0;
mx_sizes = [13.95, 14.05, 14.15, 14.25];
$fn = 48;

difference() {
    cube([strip_w, strip_d, strip_h]);

    // 4 Stepped MX Switch Sockets
    for (i = [0:3]) {
        s = mx_sizes[i];
        translate([4.0 + i * 18.0, (strip_d - s)/2.0, 2.6])
            cube([s, s, strip_h]);
    }

    // Lube Brush / Tweezers Test Port (Dia 10.6mm)
    translate([79.0, strip_d/2.0, 2.6])
        cylinder(d=10.6, h=strip_h);
}
