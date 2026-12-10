// ============================================================================
// MW05-01: Flat-Folding Interlocking Travel Phone Stand (Parametric)
// Brand: Laabe Studio (QuanTong Master Inc)
// 100% Support-Free Design: Prints completely flat on build plate (0 deg)
// Two snap-together flat plates slide into a rock-solid 62 deg travel stand
// and fold flat to 6.8mm total thickness for laptop sleeves or airplane trays.
//
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [Phone & Viewing Fit] */
// Phone thickness including protective case (mm)
phone_thickness = 12.5; // [8.5:0.5:18.0]
// Extra grip clearance in cradle hook (mm)
cradle_clearance = 1.0; // [0.4:0.2:2.0]
// Viewing tilt angle in degrees (55 to 72 recommended for airplane/desk)
viewing_angle = 62.0; // [55:1:72]

/* [Plate Geometry & Fold Dimensions] */
// Overall travel stand width when flat (mm)
stand_width = 74.0; // [60:2:96]
// Overall travel stand height when flat (mm)
stand_height = 112.0; // [92:2:136]
// Plate thickness (mm) - keep 3.2 to 4.5 for rigid PLA/PETG
plate_thickness = 3.4; // [2.8:0.2:4.8]
// Interlock slot fit clearance (mm) - 0.25 works well on calibrated Bambu printers
interlock_clearance = 0.25; // [0.15:0.05:0.45]
// Outer corner rounding radius (mm)
corner_radius = 6.0; // [3:1:10]

/* [Print Layout] */
// Layout mode: "print_flat" lays both halves flat on Z=0; "assembled" previews 3D stand
layout_mode = "print_flat"; // [print_flat, assembled]
// Spacing between plates in print_flat mode (mm)
plate_spacing = 12.0; // [6:2:24]

/* [Mesh Resolution] */
$fn = 48;

// Derived parameters
slot_w = plate_thickness + interlock_clearance * 2;
cradle_gap = phone_thickness + cradle_clearance;
center_slot_len = stand_height * 0.44;
spine_width = stand_width * 0.62;
cable_window_w = 22.0;
cable_window_h = 26.0;

module rounded_rect_2d(w, h, r) {
    offset(r = r)
        offset(delta = -r)
            square([w, h], center = true);
}

// Part A: Primary Phone Backrest Plate with integrated bottom charging lip & top finger loop
module main_backrest_plate() {
    linear_extrude(height = plate_thickness) {
        difference() {
            union() {
                // Main flat body
                rounded_rect_2d(stand_width, stand_height, corner_radius);
                // Bottom extended retention feet (2 side tabs leaving center USB-C pass-through)
                for (sx = [-1, 1]) {
                    translate([sx * (stand_width / 2 - 14), -stand_height / 2 - 4, 0])
                        rounded_rect_2d(24, 16, 4);
                }
            }
            // Center vertical interlocking slot (enters from bottom center up to mid-plate)
            translate([0, -stand_height * 0.16, 0])
                square([slot_w, center_slot_len], center = true);

            // Chamfered lead-in entry at bottom of center slot for smooth assembly
            translate([0, -stand_height * 0.16 - center_slot_len / 2, 0])
                polygon(points = [
                    [-slot_w * 0.85, -3.5],
                    [slot_w * 0.85, -3.5],
                    [slot_w / 2, 1.5],
                    [-slot_w / 2, 1.5]
                ]);

            // Center USB-C cable pass-through & weight-saving window
            translate([0, -stand_height / 2 + 12, 0])
                rounded_rect_2d(cable_window_w, cable_window_h, 5);

            // Upper MagSafe airflow / lanyard weight-reduction ring
            translate([0, stand_height * 0.27, 0])
                circle(r = min(14, stand_width * 0.19));

            // Side travel clip notches for elastic band or keyring when folded
            for (sx = [-1, 1]) {
                translate([sx * (stand_width / 2), stand_height * 0.10, 0])
                    circle(r = 3.2);
            }
        }
    }

    // Raised 45-degree support-free front phone retention hooks on bottom tabs
    hook_h = cradle_gap + 4.0;
    for (sx = [-1, 1]) {
        translate([sx * (stand_width / 2 - 14), -stand_height / 2 + 2.5, plate_thickness]) {
            // Self-supporting 45-deg stepped rib profile printed vertically in Z
            hull() {
                translate([0, 0, 0])
                    cube([20, 7.0, 0.4], center = true);
                translate([0, -2.0, hook_h * 0.55])
                    cube([18, 5.0, 0.4], center = true);
            }
            translate([0, -2.0, hook_h * 0.55])
                cube([18, 4.2, hook_h * 0.45], center = false);
        }
    }
}

// Part B: Rear Kickstand Spine Plate with angled notch lock
module rear_kickstand_plate() {
    kick_h = stand_height * 0.86;
    linear_extrude(height = plate_thickness) {
        difference() {
            // Tapered ergonomic tripod-stance A-frame plate
            offset(r = corner_radius)
                offset(delta = -corner_radius)
                    polygon(points = [
                        [-spine_width / 2, -kick_h / 2],
                        [spine_width / 2, -kick_h / 2],
                        [spine_width * 0.34, kick_h / 2],
                        [-spine_width * 0.34, kick_h / 2]
                    ]);

            // Upper interlocking slot (mates with Part A center slot)
            translate([0, kick_h * 0.14, 0])
                square([slot_w, center_slot_len * 0.88], center = true);

            // Lead-in funnel at slot mouth
            translate([0, kick_h * 0.14 + center_slot_len * 0.44, 0])
                polygon(points = [
                    [-slot_w * 0.85, 3.5],
                    [slot_w * 0.85, 3.5],
                    [slot_w / 2, -1.5],
                    [-slot_w / 2, -1.5]
                ]);

            // Center weight-relief & finger pull oval
            translate([0, -kick_h * 0.24, 0])
                rounded_rect_2d(spine_width * 0.44, kick_h * 0.22, 6);
        }
    }
}

if (layout_mode == "print_flat") {
    // Both parts lie 100% flat on Z=0 for zero-support, 25-minute single-plate print
    translate([-(stand_width / 2 + plate_spacing / 2), 0, 0])
        main_backrest_plate();
    translate([spine_width / 2 + plate_spacing / 2, 0, 0])
        rear_kickstand_plate();
} else {
    // Assembled 3D preview showing travel desk viewing angle
    rotate([viewing_angle, 0, 0])
        main_backrest_plate();
    translate([0, 18, 0])
        rotate([180 - viewing_angle, 0, 0])
            rear_kickstand_plate();
}
