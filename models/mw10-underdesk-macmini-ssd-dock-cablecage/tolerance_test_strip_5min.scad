// ============================================================================
// MW10 Plate 2: 5-Minute Tolerance Calibration Strip (0.15mm - 0.35mm)
// Brand: Laabe Studio (QuanTong Master Inc)
// Print time: ~5 min | Filament: ~4g | Layer height: 0.20mm
// ============================================================================

clearances = [0.15, 0.20, 0.25, 0.30, 0.35];
gauge_w    = 10.0;
strip_h    = 5.0;
base_h     = 1.4;

module tolerance_strip() {
    difference() {
        cube([71.0, 22.0, strip_h]);
        for (i = [0 : len(clearances)-1]) {
            x_off = 3.0 + i * 13.5;
            w = gauge_w + clearances[i];
            translate([x_off, -0.5, base_h])
                cube([w, 16.5, strip_h]);
        }
    }
    // Companion 10.0mm calibration coupon
    translate([75.0, 0, 0])
        cube([gauge_w, 16.0, strip_h]);
}

tolerance_strip();
