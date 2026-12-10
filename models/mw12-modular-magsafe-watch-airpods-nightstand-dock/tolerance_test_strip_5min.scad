// ============================================================================
// MW12 Plate 2: 5-Minute Charger Puck Thickness & USB-C Cable Tolerance Strip
// Brand: Laabe Studio (QuanTong Master Inc)
// Print Time: ~5 minutes | Filament: ~4.4g | Supports: NONE
// ============================================================================

strip_w = 82.0;
strip_d = 26.0;
strip_h = 8.0;

puck_slot_widths = [5.8, 6.0, 6.2];   // Test fit MagSafe / Watch puck thickness
cable_widths     = [3.4, 3.8, 4.2];   // Test snap-fit for braided/silicone USB-C

difference() {
    cube([strip_w, strip_d, strip_h]);

    // 3 Puck thickness calibration slots
    for (i = [0:2]) {
        w = puck_slot_widths[i];
        translate([11 + i*18 - w/2, 6.0, 3.0])
            cube([w, 14.0, strip_h]);
    }

    // 3 USB-C cable grip channels
    xs_c = [61.0, 68.5, 76.5];
    for (i = [0:2]) {
        cw = cable_widths[i];
        translate([xs_c[i] - cw/2, 4.0, 3.2])
            cube([cw, 18.0, strip_h]);
    }
}
