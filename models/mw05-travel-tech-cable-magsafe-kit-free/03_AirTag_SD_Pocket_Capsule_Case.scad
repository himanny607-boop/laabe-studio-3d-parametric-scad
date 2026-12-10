// ============================================================================
// MW05-03: AirTag + Dual SD / Triple MicroSD Travel Capsule Case (Parametric)
// Brand: Laabe Studio (QuanTong Master Inc)
// 100% Support-Free Design: True 45-degree dovetail sliding lid & recessed tray
// Holds 1x Apple AirTag (31.9mm dia) + 2x Full SD Cards + 3x MicroSD Cards
// plus integrated carabiner lanyard loop for carry-on tech pouches.
//
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [Device & Media Slot Tolerances] */
// AirTag pocket diameter (mm) - Apple AirTag is 31.9mm; 32.5mm gives snug slip fit
airtag_diameter = 32.5; // [32.0:0.1:33.5]
// AirTag pocket depth (mm) - Apple AirTag is 8.0mm tall
airtag_depth = 8.4; // [8.0:0.2:9.4]
// Full-size SD card slot width (24.0mm nominal + clearance)
sd_width = 24.8; // [24.4:0.1:25.4]
// Full-size SD card slot thickness (2.1mm nominal + clearance)
sd_thickness = 2.7; // [2.4:0.1:3.2]
// MicroSD card slot width (11.0mm nominal + clearance)
microsd_width = 11.7; // [11.3:0.1:12.4]
// MicroSD card slot thickness (1.0mm nominal + clearance)
microsd_thickness = 1.6; // [1.3:0.1:2.0]

/* [Capsule Shell & Dovetail Lid] */
// Capsule outer length (mm)
capsule_length = 86.0; // [80:2:98]
// Capsule outer width (mm)
capsule_width = 48.0; // [44:2:56]
// Capsule body height (mm)
capsule_height = 13.5; // [12.0:0.5:16.0]
// Dovetail sliding lid tolerance (mm)
rail_clearance = 0.28; // [0.15:0.05:0.45]
// Enable integrated carry-on carabiner loop
include_lanyard_loop = true;

/* [Print Layout] */
layout_mode = "print_flat"; // [print_flat, assembled]

/* [Mesh Resolution] */
$fn = 56;

// Derived geometry
corner_r = 9.0;
lid_thickness = 2.8;
rail_depth = 2.2;
inner_lid_w = capsule_width - 8.4;

module capsule_outline(l, w, r) {
    hull() {
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (l / 2 - r), sy * (w / 2 - r), 0])
                circle(r = r);
        }
    }
}

// 45-degree dovetail prism along X axis (zero overhang > 45 deg)
module dovetail_prism(len_x, bottom_w, h) {
    top_w = bottom_w - h * 2;
    rotate([90, 0, 90])
        linear_extrude(height = len_x, center = true)
            polygon(points = [
                [-bottom_w / 2, 0],
                [bottom_w / 2, 0],
                [top_w / 2, h],
                [-top_w / 2, h]
            ]);
}

// Part 1: Main Travel Capsule Body
module travel_capsule_body() {
    difference() {
        union() {
            // Bottom 45-deg chamfered base transitioning smoothly to full body
            hull() {
                linear_extrude(height = 0.2)
                    offset(delta = -1.2)
                        capsule_outline(capsule_length, capsule_width, corner_r);
                translate([0, 0, 1.2])
                    linear_extrude(height = 0.2)
                        capsule_outline(capsule_length, capsule_width, corner_r);
            }
            translate([0, 0, 1.2])
                linear_extrude(height = capsule_height - 1.2)
                    capsule_outline(capsule_length, capsule_width, corner_r);

            // Optional carabiner / keyring ear on left end (-X)
            if (include_lanyard_loop) {
                translate([-capsule_length / 2 - 4.5, 0, 0])
                    linear_extrude(height = 6.0)
                        difference() {
                            circle(r = 9.0);
                            circle(r = 4.6);
                        }
            }
        }

        // 1. AirTag precision circular recess (left bay)
        translate([-capsule_length * 0.21, 0, capsule_height - lid_thickness - airtag_depth])
            cylinder(h = airtag_depth + lid_thickness + 1.0, r = airtag_diameter / 2);

        // AirTag finger-lift scoop notch
        translate([-capsule_length * 0.21 - airtag_diameter / 2 + 1.0, 0, capsule_height - lid_thickness - 4.2])
            cylinder(h = 6.0, r = 5.0);

        // 2. Two Full-Size SD Card upright slots (centered cleanly around Y=0)
        translate([capsule_length * 0.12, -sd_width / 2, capsule_height - lid_thickness - 8.0]) {
            for (i = [0, 1]) {
                translate([i * (sd_thickness + 3.0), 0, 0])
                    cube([sd_thickness, sd_width, 10.0]);
            }
        }

        // 3. Three MicroSD Card slots (far-right bay)
        translate([capsule_length * 0.30, -17.5, capsule_height - lid_thickness - 7.5]) {
            for (j = [0, 1, 2]) {
                translate([0, j * (microsd_width + 2.2), 0])
                    cube([microsd_thickness + 3.2, microsd_width, 9.5]);
            }
        }

        // 4. Support-free 45-degree dovetail channel opening cleanly on +X end
        translate([3.5, 0, capsule_height - lid_thickness])
            dovetail_prism(capsule_length - 1.0, inner_lid_w, lid_thickness + 0.1);

        // Micro snap-detent dimples inside rail wall
        for (sy = [-1, 1]) {
            translate([capsule_length * 0.32, sy * (inner_lid_w / 2 - 1.0), capsule_height - lid_thickness / 2])
                sphere(r = 0.75, $fn = 18);
        }
    }
}

// Part 2: Matching 45-Degree Dovetail Sliding Lid with thumb grip ribs
module travel_capsule_lid() {
    lid_len = capsule_length - 7.5;
    lid_w = inner_lid_w - rail_clearance * 2;
    difference() {
        union() {
            dovetail_prism(lid_len, lid_w, lid_thickness - 0.15);
            // Tactile thumb grip ribs on top face
            for (i = [-2 : 2]) {
                translate([lid_len * 0.28 + i * 3.2, 0, lid_thickness - 0.2])
                    cube([1.3, lid_w * 0.48, 0.85], center = true);
            }
            // Matching snap-detent nubs
            for (sy = [-1, 1]) {
                translate([lid_len * 0.30, sy * (lid_w / 2 - 0.9), lid_thickness / 2])
                    sphere(r = 0.65, $fn = 18);
            }
        }
        // Subtle front chamfer for smooth slide-in start
        translate([-lid_len / 2, 0, lid_thickness])
            rotate([0, 45, 0])
                cube([2.2, lid_w + 4, 2.2], center = true);
    }
}

if (layout_mode == "print_flat") {
    travel_capsule_body();
    translate([0, capsule_width + 12, 0])
        travel_capsule_lid();
} else {
    travel_capsule_body();
    translate([3.5, 0, capsule_height - lid_thickness + 0.1])
        travel_capsule_lid();
}
