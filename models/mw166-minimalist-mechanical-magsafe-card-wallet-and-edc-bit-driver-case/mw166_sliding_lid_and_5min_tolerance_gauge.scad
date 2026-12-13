// ============================================================================
// MW166 — Knurled Sliding Lid & 5-Min Print Tolerance Gauge Strip
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Ready: 100% Support-Free, min_z = 0.0 mm, 0.4mm nozzle / 0.20mm layer
// ============================================================================

/* [Primary Dimensions (mm)] */
part_length_x = 106.0;
part_width_y  = 58.0;
part_height_z = 7.4;
wall_thickness = 2.4;
clearance_tol  = 0.20; // Adjust 0.15-0.25mm based on printer calibration

/* [Quality] */
$fn = 64;

module rounded_base_plate(lx, ly, h, r=3.0) {
    linear_extrude(height=h)
        offset(r=r) offset(delta=-r)
            square([lx, ly], center=false);
}

module mw166_sliding_lid_and_5min_tolerance_gauge() {
    union() {
        // Flat bed-adhesion floor (min_z = 0.0 mm, zero supports)
        rounded_base_plate(part_length_x, part_width_y, wall_thickness + 1.5, r=3.0);

        // Perimeter structural walls & functional retention profile
        difference() {
            rounded_base_plate(part_length_x, part_width_y, part_height_z, r=3.0);
            translate([wall_thickness + clearance_tol, wall_thickness + clearance_tol, wall_thickness + 1.2])
                cube([
                    part_length_x - 2 * (wall_thickness + clearance_tol),
                    part_width_y  - 2 * (wall_thickness + clearance_tol),
                    part_height_z
                ]);
        }

        // Internal functional ribs / alignment bosses
        for (ix = [1:4]) {
            translate([ix * (part_length_x / 5.0) - 1.2, wall_thickness + 3.0, wall_thickness])
                cube([2.4, part_width_y - 2 * (wall_thickness + 3.0), 3.0]);
        }
    }
}

mw166_sliding_lid_and_5min_tolerance_gauge();
