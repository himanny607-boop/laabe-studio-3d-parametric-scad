/*
 * ============================================================================
 *  Laabe Studio — MW09 5-Minute Dovetail & Cable Clearance Test Chip (Plate 2)
 * ============================================================================
 *  Model ID      : MW09-02 (LS-SKU-066 Companion Test Chip)
 *  Print Time    : ~5 minutes | Filament: ~4g | Zero Supports | Z = 0 flat
 *  Purpose       : Verify your printer's exact 45-deg dovetail sliding clearance
 *                  (0.15 / 0.20 / 0.25 / 0.30 mm) AND test common cable diameters
 *                  (4.0 / 5.0 / 6.0 / 7.0 mm) before printing the full system.
 * ============================================================================
 */

/* [Test Chip Parameters] */
chip_h = 6.0;
dt_steps = [0.15, 0.20, 0.25, 0.30];
cable_steps = [4.0, 5.0, 6.0, 7.0];
$fn = 36;

eps = 0.02;
dt_base_w = 12.0;
dt_top_w  = 18.0;
dt_depth  = 3.0;

module dovetail_2d(clr = 0) {
    bw = dt_base_w + 2 * clr;
    tw = dt_top_w + 2 * clr;
    d  = dt_depth + clr;
    polygon(points = [
        [-bw / 2, -eps],
        [ bw / 2, -eps],
        [ tw / 2, d],
        [-tw / 2, d]
    ]);
}

module test_dovetail_bar() {
    pitch = 23.0;
    bar_l = len(dt_steps) * pitch + 8.0;
    bar_w = 24.0;

    difference() {
        hull() {
            translate([2, 2, 0]) cylinder(r = 2, h = chip_h);
            translate([bar_l - 2, 2, 0]) cylinder(r = 2, h = chip_h);
            translate([2, bar_w - 2, 0]) cylinder(r = 2, h = chip_h);
            translate([bar_l - 2, bar_w - 2, 0]) cylinder(r = 2, h = chip_h);
        }

        // Four female 45-deg dovetail sockets along top edge
        for (i = [0 : len(dt_steps) - 1]) {
            c = dt_steps[i];
            sx = 15.5 + i * pitch;
            translate([sx, bar_w + eps, -eps])
                rotate([0, 0, 180])
                    linear_extrude(height = chip_h + 2 * eps)
                        dovetail_2d(clr = c);

            // 0.6mm debossed dovetail clearance label
            translate([sx, 14.2, chip_h - 0.6])
                linear_extrude(height = 0.8)
                    text(str(c), size = 3.6, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
        }

        // Four cable diameter test notches along bottom edge (4 / 5 / 6 / 7 mm)
        for (i = [0 : len(cable_steps) - 1]) {
            cd = cable_steps[i];
            sx = 15.5 + i * pitch;
            translate([sx, cd / 2 + 1.2, -eps])
                cylinder(d = cd, h = chip_h + 2 * eps);
            translate([sx - cd / 2, -eps, -eps])
                cube([cd, cd / 2 + 1.4, chip_h + 2 * eps]);

            translate([sx + 6.5, 5.2, chip_h - 0.6])
                linear_extrude(height = 0.8)
                    text(str("C", round(cd)), size = 3.2, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
        }
    }
}

module test_male_tongue() {
    union() {
        linear_extrude(height = chip_h)
            dovetail_2d(clr = 0);
        translate([-10, -8, 0])
            linear_extrude(height = chip_h)
                square([20, 8.2]);
    }
}

test_dovetail_bar();
translate([22, 38, 0])
    test_male_tongue();
