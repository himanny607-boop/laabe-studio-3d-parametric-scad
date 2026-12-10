/*
 * ============================================================================
 *  Laabe Studio — Gridfinity 1x1 Magnetic Paperclip & SIM Pin Scoop Cup
 * ============================================================================
 *  Model ID      : MW02-02
 *  Series        : MW02_Gridfinity_Compatible_Modular_DeskSet
 *  Author        : Laabe Studio (QuanTong Master Inc)
 *  Compatibility : Standard 42mm Gridfinity Baseplates (1x1 unit = 41.5 x 41.5mm)
 *  Printability  : 100% Support-Free FDM (flat on Z = 0, smooth interior scoop)
 *  Highlights    : Curved finger-scoop inner wall for effortless small-item
 *                  pickup + Rear SIM ejector pin dock + 2x MicroSD/SIM slots
 *                  + Optional center 8x3mm neodymium retention magnet socket
 * ============================================================================
 */

/* [Gridfinity Standard Parameters] */
// Total bin height above Z=0 in mm (4U = 28mm, 5U = 35mm, 6U = 42mm)
total_height = 35.0; // [24:1:56]
// Outer wall thickness (mm)
wall_thickness = 2.4; // [1.8:0.2:3.6]
// Include standard 6x2mm corner Gridfinity baseplate magnet holes
enable_base_magnets = true;
// Include center 8x3mm bottom magnet pocket to magnetically hold paperclips inside
enable_center_retention_magnet = true;
// Include top Gridfinity stacking lip (45-deg self-supporting chamfer)
enable_stacking_lip = true;

/* [Ergonomic Scoop & SIM Pin Dock] */
// Radius of the curved interior finger-scoop ramp along the front wall (mm)
scoop_radius = 14.0; // [8:1:20]
// Rear deck thickness housing the SIM ejector pin & MicroSD slots (mm)
rear_dock_depth = 8.5; // [6.5:0.5:12.0]
// SIM ejector pin slot width (mm)
sim_pin_width = 7.8; // [6.0:0.2:10.5]
// SIM ejector pin slot thickness (mm)
sim_pin_thickness = 2.2; // [1.6:0.2:3.4]
// Include two MicroSD / Nano-SIM vertical keeper slots beside the SIM pin
enable_microsd_slots = true;

/* [Mesh & Standard Constants] */
grid_pitch = 42.0;
grid_clearance = 0.5;
$fn = 56;

// ---- Derived Dimensions ----
outer_w = grid_pitch - grid_clearance; // 41.5mm
outer_d = grid_pitch - grid_clearance; // 41.5mm
outer_r = 3.75;
foot_h  = 4.75;
floor_z = 6.6;

module rounded_rect_2d(w, d, r) {
    rr = min(r, min(w, d) / 2 - 0.01);
    offset(r = rr)
        square([w - 2 * rr, d - 2 * rr], center = true);
}

module gridfinity_single_foot() {
    hull() {
        linear_extrude(height = 0.02)
            rounded_rect_2d(35.6, 35.6, 0.8);
        translate([0, 0, 0.80])
            linear_extrude(height = 0.02)
                rounded_rect_2d(37.2, 37.2, 1.6);
    }
    translate([0, 0, 0.80])
        linear_extrude(height = 1.80)
            rounded_rect_2d(37.2, 37.2, 1.6);
    hull() {
        translate([0, 0, 2.59])
            linear_extrude(height = 0.02)
                rounded_rect_2d(37.2, 37.2, 1.6);
        translate([0, 0, foot_h - 0.02])
            linear_extrude(height = 0.02)
                rounded_rect_2d(41.5, 41.5, outer_r);
    }
}

module stacking_lip_rim(base_z) {
    // Support-free 45-degree Gridfinity-compatible top stacking rim (3.6mm tall)
    difference() {
        translate([0, 0, base_z])
            linear_extrude(height = 3.6)
                rounded_rect_2d(outer_w, outer_d, outer_r);
        union() {
            // Inner 45-degree flared bevel
            hull() {
                translate([0, 0, base_z - 0.05])
                    linear_extrude(height = 0.05)
                        rounded_rect_2d(outer_w - 5.2, outer_d - 5.2, max(1.0, outer_r - 2.6));
                translate([0, 0, base_z + 1.8])
                    linear_extrude(height = 0.05)
                        rounded_rect_2d(outer_w - 2.4, outer_d - 2.4, max(1.2, outer_r - 1.2));
            }
            // Upper clearance step
            translate([0, 0, base_z + 1.8])
                linear_extrude(height = 2.0)
                    rounded_rect_2d(outer_w - 2.4, outer_d - 2.4, max(1.2, outer_r - 1.2));
        }
    }
}

module curved_scoop_cavity(cw, cd, ch, r_scoop) {
    // Smooth horizontal-cylinder-swept floor scoop along front wall (Y = -cd/2)
    // Ensures zero sharp bottom corners so paperclips slide right onto your fingertip!
    rs = min(r_scoop, min(cd * 0.68, ch * 0.72));
    intersection() {
        // Horizontal rounded footprint
        linear_extrude(height = ch + 4.0)
            rounded_rect_2d(cw, cd, 2.6);
        // Side-profile scoop curve extruded along X
        translate([-cw / 2 - 1, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = cw + 2)
                    hull() {
                        // Curved front ramp cylinder center
                        translate([-cd / 2 + rs, rs])
                            circle(r = rs);
                        // Upper front edge
                        translate([-cd / 2, ch + 2])
                            square([0.1, 0.1]);
                        // Rear lower floor (gentle 4mm fillet)
                        translate([cd / 2 - 4.0, 4.0])
                            circle(r = 4.0);
                        // Upper rear edge
                        translate([cd / 2 - 0.1, ch + 2])
                            square([0.1, 0.1]);
                    }
    }
}

module paperclip_and_sim_cup() {
    cav_w = outer_w - 2 * wall_thickness;
    cav_d = outer_d - wall_thickness - rear_dock_depth;
    cav_cy = -outer_d / 2 + wall_thickness + cav_d / 2;
    cav_h = total_height - floor_z;
    rear_cy = outer_d / 2 - rear_dock_depth / 2 - 0.4;

    difference() {
        union() {
            gridfinity_single_foot();
            translate([0, 0, foot_h - 0.02])
                linear_extrude(height = total_height - foot_h + 0.02)
                    rounded_rect_2d(outer_w, outer_d, outer_r);
            if (enable_stacking_lip) {
                stacking_lip_rim(total_height - 0.02);
            }
        }

        // Standard 4x corner baseplate magnets (6x2mm)
        if (enable_base_magnets) {
            for (sx = [-13.0, 13.0]) {
                for (sy = [-13.0, 13.0]) {
                    translate([sx, sy, -0.05])
                        cylinder(h = 2.45, d = 6.5);
                }
            }
        }

        // Optional center 8x3mm neodymium retention magnet socket (glued from bottom)
        // Leaves a thin 1.6mm floor barrier so paperclips gently snap to the tray floor
        if (enable_center_retention_magnet) {
            translate([0, cav_cy, -0.05])
                cylinder(h = 3.45, d = 8.4);
        }

        // Main curved finger-scoop paperclip cavity
        translate([0, cav_cy, floor_z])
            curved_scoop_cavity(cav_w, cav_d, cav_h + (enable_stacking_lip ? 3.8 : 0.2), scoop_radius);

        // Rear SIM Ejector Pin vertical dock (center of rear deck)
        sim_depth = min(22.0, total_height - floor_z - 1.5);
        translate([0, rear_cy, total_height - sim_depth])
            linear_extrude(height = sim_depth + 4.0)
                rounded_rect_2d(sim_pin_width, sim_pin_thickness, 0.8);
        // Chamfered lead-in funnel for SIM pin
        hull() {
            translate([0, rear_cy, total_height - 1.5])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(sim_pin_width, sim_pin_thickness, 0.8);
            translate([0, rear_cy, total_height + 0.1])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(sim_pin_width + 2.4, sim_pin_thickness + 2.0, 1.2);
        }

        // Optional flanking MicroSD / Nano-SIM keeper slots
        if (enable_microsd_slots) {
            for (sx = [-12.2, 12.2]) {
                translate([sx, rear_cy, total_height - 13.5])
                    linear_extrude(height = 17.5)
                        rounded_rect_2d(11.8, 1.8, 0.5);
            }
        }
    }
}

paperclip_and_sim_cup();
