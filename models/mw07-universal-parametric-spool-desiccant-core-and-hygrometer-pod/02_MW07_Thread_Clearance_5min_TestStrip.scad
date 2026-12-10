/*
 * ============================================================================
 *  Laabe Studio — MW07 5-Minute Twist-Lock Clearance Test Strip (Plate 2)
 * ============================================================================
 *  Model ID      : MW07-02 (LS-SKU-064 Companion Test Strip)
 *  Print Time    : ~6 minutes | Filament: ~5g | Zero Supports | Z = 0 flat
 *  Purpose       : Print BEFORE the full desiccant core to dial in the exact
 *                  bayonet clearance (0.25 / 0.30 / 0.35 / 0.40 mm) for your
 *                  specific filament (Matte PLA vs PETG).
 * ============================================================================
 */

/* [Test Strip Parameters] */
// Test lug height matching MW07-01 (mm)
lug_depth = 1.45;
lug_flat_h = 1.6;
// Base plate thickness (mm)
base_h = 2.4;
// Four clearance steps tested (mm)
clr_values = [0.25, 0.30, 0.35, 0.40];
$fn = 36;

eps = 0.02;
lug_total_h = 2 * lug_depth + lug_flat_h;

module test_key_plug() {
    // Small snap-in key with exact 45-deg bayonet profile to slide into each slot
    w = 12.0;
    t = 4.0;
    union() {
        // Grip handle
        hull() {
            translate([0, -10, 0]) cylinder(r = 5.5, h = t);
            translate([0, -2, 0])  cube([w, 2.0, t], center = false);
        }
        // 45-deg trapezoidal lug tooth
        translate([0, 0, 0])
            linear_extrude(height = t)
                polygon(points = [
                    [0, 0],
                    [w, 0],
                    [w + lug_depth, lug_depth],
                    [w + lug_depth, lug_depth + lug_flat_h],
                    [w, lug_total_h],
                    [0, lug_total_h]
                ]);
    }
}

module test_gauge_bar() {
    slot_pitch = 22.0;
    bar_len = len(clr_values) * slot_pitch + 10.0;
    bar_w   = 20.0;
    bar_h   = base_h + 4.4;

    difference() {
        // Chamfered gauge bar body
        hull() {
            translate([2, 2, 0]) cylinder(r = 2, h = bar_h);
            translate([bar_len - 2, 2, 0]) cylinder(r = 2, h = bar_h);
            translate([2, bar_w - 2, 0]) cylinder(r = 2, h = bar_h);
            translate([bar_len - 2, bar_w - 2, 0]) cylinder(r = 2, h = bar_h);
        }

        // Four progressively widened 45-deg test slots
        for (i = [0 : len(clr_values) - 1]) {
            c = clr_values[i];
            sx = 6.0 + i * slot_pitch;
            translate([sx, bar_w - lug_total_h - 2 * c - 2.0, base_h - eps])
                linear_extrude(height = 5.0)
                    polygon(points = [
                        [-c, -c],
                        [12.0 + c, -c],
                        [12.0 + lug_depth + c, lug_depth],
                        [12.0 + lug_depth + c, lug_depth + lug_flat_h + c],
                        [12.0 + c, lug_total_h + 2 * c],
                        [-c, lug_total_h + 2 * c]
                    ]);

            // 0.6mm debossed clearance value label (zero stringing)
            translate([sx + 6.5, 5.2, bar_h - 0.6])
                linear_extrude(height = 0.8)
                    text(str(c), size = 4.2, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
        }
    }
}

// Plate 2 Layout: Gauge bar + matching test key side-by-side
test_gauge_bar();
translate([14, 34, 0])
    test_key_plug();
