/*
 * ============================================================================
 *  Laabe Studio — MW08 Plate 2: 5-Minute 4-Step Tolerance Test Strip
 * ============================================================================
 *  Model ID      : MW08-02 (LS-SKU-065 Companion Plate 2 Test Strip)
 *  Print Time    : ~5 minutes | Filament: ~4.5g | Zero Supports | Z = 0 flat
 *  Purpose       : Eliminates 100% of "magnets too tight / MagSafe puck loose"
 *                  failures BEFORE committing to the 2.5h main dock print!
 *                  Tests:
 *                    1) Four 6x2mm magnet pockets with 0.6mm 45-deg anti-elephant-foot
 *                       bevel: 6.05 / 6.10 / 6.15 / 6.20 mm
 *                    2) Two MagSafe puck arc gauges: nominal (puck_dia) & +0.25mm
 * ============================================================================
 */

/* [Test Strip Parameters] */
// Base MagSafe puck diameter to test (Apple OEM = 56.2mm; 3rd-party = 58.5-60.2mm)
test_puck_dia = 56.2; // [55.5:0.1:61.0]
// Strip total height (mm)
strip_h = 5.4;
// Four 6x2mm magnet hole test diameters (mm)
magnet_steps = [6.05, 6.10, 6.15, 6.20];
$fn = 48;

eps = 0.02;
safe_puck_dia = min(61.0, max(55.5, test_puck_dia));

// Identical 45-deg anti-elephant-foot pocket geometry used in MW08-01
module gridfinity_magnet_pocket(dia = 6.15, depth = 2.3) {
    union() {
        translate([0, 0, -eps])
            cylinder(d1 = dia + 1.2, d2 = dia, h = 0.6 + eps);
        translate([0, 0, 0.58])
            cylinder(d = dia, h = depth - 0.58 + eps);
    }
}

module mw08_plate2_tolerance_strip() {
    strip_len = 86.0;
    strip_w   = 26.0;
    puck_r1   = safe_puck_dia / 2;
    puck_r2   = (safe_puck_dia + 0.25) / 2;

    difference() {
        // 45-deg bottom-chamfered rectangular test bar (prints flat on Z = 0)
        union() {
            hull() {
                linear_extrude(height = 0.05)
                    offset(r = 2.2)
                        square([strip_len - 5.6, strip_w - 5.6], center = true);
                translate([0, 0, 0.6])
                    linear_extrude(height = 0.05)
                        offset(r = 2.8)
                            square([strip_len - 5.6, strip_w - 5.6], center = true);
            }
            translate([0, 0, 0.58])
                linear_extrude(height = strip_h - 0.58)
                    offset(r = 2.8)
                        square([strip_len - 5.6, strip_w - 5.6], center = true);
        }

        // 1. Four 6x2mm magnet pockets across bottom face (test flip-over fit!)
        for (i = [0 : len(magnet_steps) - 1]) {
            px = -25.5 + i * 17.0;
            d_val = magnet_steps[i];
            translate([px, -3.5, 0])
                gridfinity_magnet_pocket(dia = d_val, depth = 2.4);

            // 0.6mm debossed top label (zero stringing)
            translate([px, -4.5, strip_h - 0.6])
                linear_extrude(height = 0.8)
                    text(str(d_val), size = 3.8, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
        }

        // 2. Left-end MagSafe arc test notch (Exact test_puck_dia)
        translate([-strip_len / 2 - puck_r1 + 5.8, 0, 1.6])
            cylinder(r = puck_r1, h = strip_h);
        translate([-strip_len / 2 + 10.5, 7.5, strip_h - 0.6])
            linear_extrude(height = 0.8)
                text("P0", size = 3.6, halign = "center", valign = "center",
                     font = "Liberation Sans:style=Bold");

        // 3. Right-end MagSafe arc test notch (test_puck_dia + 0.25mm)
        translate([strip_len / 2 + puck_r2 - 5.8, 0, 1.6])
            cylinder(r = puck_r2, h = strip_h);
        translate([strip_len / 2 - 10.5, 7.5, strip_h - 0.6])
            linear_extrude(height = 0.8)
                text("P+", size = 3.6, halign = "center", valign = "center",
                     font = "Liberation Sans:style=Bold");

        // 4. Center header deboss
        translate([0, 7.8, strip_h - 0.6])
            linear_extrude(height = 0.8)
                text("MW08 TEST", size = 3.6, halign = "center", valign = "center",
                     font = "Liberation Sans:style=Bold");
    }
}

mw08_plate2_tolerance_strip();
