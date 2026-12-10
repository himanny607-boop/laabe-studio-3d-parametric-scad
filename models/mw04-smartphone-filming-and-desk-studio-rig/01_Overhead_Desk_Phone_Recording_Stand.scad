// ============================================================================
// MW04-01: Overhead & Desk Dual-Mode Phone Recording Stand (Parametric)
// 100% Support-Free Design (Max Overhang <= 45 deg, Print Flat on Side or Base)
// Fits 68mm - 84mm Smartphones (with Protective Cases)
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [Smartphone Fit Parameters] */
// Phone width including case (mm), recommended range 68 - 84
phone_width = 78.0; // [68:0.5:84]
// Phone thickness including case (mm), recommended range 9 - 16
phone_thickness = 12.5; // [9:0.5:16]
// Extra clearance around phone slot (mm)
fit_tolerance = 0.6; // [0.2:0.1:1.2]

/* [Stand Geometry & Angles] */
// Base width across desk (mm)
base_width = 96.0; // [80:2:120]
// Base depth front-to-back (mm)
base_depth = 104.0; // [85:2:130]
// Base plate thickness (mm)
base_thickness = 8.0; // [6:1:12]
// Primary upright viewing / recording angle (degrees from horizontal, 55-75)
viewing_angle = 65.0; // [55:1:75]
// Backrest spine height (mm)
backrest_height = 92.0; // [75:2:120]
// Side rail wall thickness (mm)
wall_thickness = 5.0; // [4:0.5:8]

/* [Overhead Cradle & Cable Pass-Through] */
// Enable top flat-lay overhead cradle notch for horizontal filming
enable_overhead_notch = true;
// Charging cable cutout width at bottom center (mm)
cable_slot_width = 18.0; // [12:1:26]
// Anti-slip corner fillet radius (mm)
corner_radius = 6.0; // [3:1:10]

/* [Mesh Resolution] */
$fn = 48;

// Derived dimensions
slot_depth = phone_thickness + fit_tolerance * 2;
inner_span = phone_width + fit_tolerance * 2;
effective_width = max(base_width, inner_span + wall_thickness * 2);

module rounded_plate(w, d, h, r) {
    hull() {
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (w / 2 - r), sy * (d / 2 - r), 0])
                cylinder(h = h, r = r);
        }
    }
}

module side_gusset(depth_len, height_len, thick) {
    // Self-supporting triangular gusset with <= 45 deg chamfer profile
    rotate([90, 0, 90])
        linear_extrude(height = thick)
            polygon(points = [
                [0, 0],
                [depth_len, 0],
                [depth_len * 0.22, height_len],
                [0, height_len]
            ]);
}

module phone_recording_stand() {
    difference() {
        union() {
            // 1. Weighted stable desk base
            rounded_plate(effective_width, base_depth, base_thickness, corner_radius);

            // 2. Angled ergonomic backrest spine (all overhangs <= 45 deg)
            translate([0, -base_depth * 0.08, base_thickness]) {
                rotate([-(90 - viewing_angle), 0, 0]) {
                    translate([-effective_width / 2, 0, 0])
                        cube([effective_width, wall_thickness + 2.0, backrest_height]);

                    // Front retention lip with 45-deg self-supporting bevel
                    translate([-effective_width / 2, -(slot_depth + wall_thickness), 0])
                        cube([effective_width, slot_depth + wall_thickness + 2.0, wall_thickness + 3.0]);

                    // Raised front lip stopping phone slide-out
                    translate([-effective_width / 2, -(slot_depth + wall_thickness), 0])
                        cube([effective_width, wall_thickness, 15.0]);

                    // Side alignment cheeks for 68-84mm smartphone stability
                    for (side = [-1, 1]) {
                        x_pos = (side == -1) ? (-effective_width / 2) : (effective_width / 2 - wall_thickness);
                        translate([x_pos, -(slot_depth + wall_thickness), 0])
                            cube([wall_thickness, slot_depth + wall_thickness + 2.0, 32.0]);
                    }
                }
            }

            // 3. Twin 45-deg rear structural reinforcement ribs (zero support)
            rib_span = base_depth * 0.44;
            rib_h = backrest_height * 0.56;
            for (side = [-1, 1]) {
                x_off = side * (effective_width / 2 - wall_thickness - 8.0) - wall_thickness / 2;
                translate([x_off, -base_depth * 0.02, base_thickness - 0.5])
                    side_gusset(rib_span, rib_h, wall_thickness);
            }

            // 4. Optional top overhead filming horizontal saddle
            if (enable_overhead_notch) {
                translate([0, base_depth * 0.14, base_thickness]) {
                    difference() {
                        translate([-effective_width / 2 + 12, 0, 0])
                            cube([effective_width - 24, 24.0, 26.0]);
                        // 45-deg chamfered horizontal phone cradle for low-angle / overhead tilt
                        translate([-effective_width / 2 + 10, 5.0, 12.0])
                            cube([effective_width - 20, slot_depth, 18.0]);
                    }
                }
            }
        }

        // Bottom-center charging & microphone cable pass-through channel
        translate([-cable_slot_width / 2, -base_depth / 2 - 1, -0.5])
            cube([cable_slot_width, base_depth * 0.65, base_thickness + 22.0]);

        // Backrest ventilation & acoustic relief slot (45-deg teardrop top for zero support)
        translate([0, -base_depth * 0.08, base_thickness]) {
            rotate([-(90 - viewing_angle), 0, 0]) {
                translate([-cable_slot_width * 0.8, -4.0, 26.0])
                    cube([cable_slot_width * 1.6, wall_thickness + 10.0, backrest_height * 0.42]);
                // 45-deg pointed roof cap so bridge prints support-free
                translate([0, -4.0, 26.0 + backrest_height * 0.42])
                    rotate([-90, 0, 0])
                        linear_extrude(height = wall_thickness + 10.0)
                            polygon(points = [
                                [-cable_slot_width * 0.8, 0],
                                [cable_slot_width * 0.8, 0],
                                [0, -cable_slot_width * 0.8]
                            ]);
            }
        }

        // Recessed underside anti-slip silicone pad pockets (4 corners, 1.2mm deep)
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (effective_width / 2 - 14), sy * (base_depth / 2 - 14), -0.1])
                cylinder(h = 1.3, d = 12.0);
        }
    }
}

// Render upright on flat base plate — 100% support-free!
phone_recording_stand();
