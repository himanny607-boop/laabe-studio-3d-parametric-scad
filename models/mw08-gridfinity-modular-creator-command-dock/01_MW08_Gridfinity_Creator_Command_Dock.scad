/*
 * ============================================================================
 *  Laabe Studio — Gridfinity Modular Creator Command Dock (Parametric)
 * ============================================================================
 *  Model ID      : MW08-01 (LS-SKU-065)
 *  Series        : MW08_Gridfinity_Modular_Creator_Command_Dock
 *  Author        : Laabe Studio
 *  Website       : https://laabe-studio.pages.dev/
 *  Compatibility : Authentic 42mm Gridfinity Baseplates (3x2 = 125.5x83.5mm)
 *                  or standalone weighted desk dock; A1 mini 180mm single-plate
 *  Printability  : 100% Support-Free FDM (Z = 0 flat, 45-deg teardrop cable
 *                  routing, 45-deg bottom chamfers, anti-elephant-foot pockets)
 *  Engineering   : Parametric MagSafe cradle with rear eject hole + labyrinth
 *                  cord lock, hidden bottom US-Quarter / M8-nut counterweight
 *                  cavity with slide-in hatch, 3 creator side-tray presets.
 * ============================================================================
 */

/* [Render & Plate Layout] */
// Select output plate (all_parts_plate puts dock + slide-in weight hatch side-by-side)
render_mode = "all_parts_plate"; // [all_parts_plate, dock_body, weight_hatch]

/* [Gridfinity Base & Anti-Tip Footprint] */
// Use authentic 42mm Gridfinity 3-stage base feet (false = flat chamfered desk base)
use_gridfinity_base = true;
// Grid units along X (3 = 125.5mm with side tray; 2 = 83.5mm compact dock)
grid_x = 3; // [2:1:3]
// Grid units along Y (locked >= 2 = 83.5mm to guarantee anti-tip stability)
grid_y = 2; // [2:1:2]
// Include bottom 6x2mm anti-elephant-foot magnet pockets in base feet
enable_magnet_holes = true;
// Magnet pocket diameter (default 6.15mm; verify with MW08-02 5-min test strip!)
magnet_dia = 6.15; // [6.00:0.05:6.35]

/* [MagSafe Charging Puck & Viewing Angle (mm)] */
// MagSafe charger puck diameter (Apple OEM = 56.2mm; 3rd-party = 58.5-60.5mm)
magsafe_puck_dia = 56.2; // [55.5:0.1:61.0]
// MagSafe puck thickness / socket depth (Apple OEM = 5.6mm)
magsafe_puck_depth = 5.6; // [5.0:0.1:7.8]
// Ergonomic phone tilt angle from horizontal (deg; 62 deg ideal for StandBy & calls)
phone_angle_deg = 62.0; // [55.0:1.0:70.0]
// Charging cable exit diameter (45-deg teardrop channel — zero supports)
cable_dia = 5.2; // [3.5:0.2:7.5]

/* [Creator Side-Tray Module (Active when grid_x == 3)] */
// Choose right-side 1x2 creator desk utility tray
side_tray_mode = "SD_USB_Creator"; // [AirPods_Watch, SD_USB_Creator, Pen_StickyNote]

/* [Counterweight Cavity & Mesh Quality] */
// Enable hidden bottom counterweight bay (fits US Quarters 24.26mm or M8 steel nuts)
enable_weight_cavity = true;
// Slide-in counterweight hatch clearance (mm)
hatch_clearance = 0.25; // [0.15:0.05:0.45]
// Curve resolution ($fn <= 64 keeps cloud Customizer responsive)
$fn = 48;

// ============================================================================
//  Defensive Clamping & Engineering Constants
// ============================================================================
eps = 0.02;

safe_gx          = min(3, max(2, round(grid_x)));
safe_gy          = 2; // Hard-clamped to 2 units (83.5mm) for anti-tip safety
grid_pitch       = 42.0;
grid_clearance   = 0.5;
outer_w          = safe_gx * grid_pitch - grid_clearance; // 125.5mm (3x2) or 83.5mm (2x2)
outer_d          = safe_gy * grid_pitch - grid_clearance; // 83.5mm
outer_r          = 3.75;
foot_h           = 4.75;

safe_magnet_dia  = min(6.35, max(6.00, magnet_dia));
safe_puck_dia    = min(61.0, max(55.5, magsafe_puck_dia));
safe_puck_depth  = min(7.8,  max(5.0,  magsafe_puck_depth));
safe_angle       = min(70.0, max(55.0, phone_angle_deg));
safe_cable_dia   = min(7.5,  max(3.5,  cable_dia));
safe_hatch_clr   = min(0.45, max(0.15, hatch_clearance));

base_deck_h      = 19.0; // Total base plinth height (houses 12mm counterweight cavity)
tower_center_x   = (safe_gx == 3) ? -21.0 : 0.0; // Left 2x2 bay when grid_x == 3
tray_center_x    = 41.5;                          // Right 1x2 bay when grid_x == 3
tower_w          = max(safe_puck_dia + 11.0, 68.0);
tower_center_y   = -2.0;
puck_center_z    = 58.0; // Elevates Pro Max phones cleanly above base lip

// Counterweight cavity dimensions (centered under MagSafe tower)
cav_w            = 54.0;
cav_d            = 26.5;
cav_h            = 12.2;
hatch_t          = 2.6;

// ============================================================================
//  Reusable Support-Free Engineering Primitives
// ============================================================================
module rounded_rect_2d(w, d, r) {
    rr = min(r, min(w, d) / 2 - 0.01);
    offset(r = rr)
        square([w - 2 * rr, d - 2 * rr], center = true);
}

// Standard 45-deg Teardrop Hole along Y axis (pointed 45-deg roof = zero supports)
module teardrop_hole_y(d = 6.0, len = 40.0) {
    r = d / 2;
    rotate([-90, 0, 0])
        linear_extrude(height = len + 2 * eps, center = true)
            union() {
                circle(r = r);
                polygon(points = [
                    [-r * cos(45), r * sin(45)],
                    [ r * cos(45), r * sin(45)],
                    [ 0,           r / sin(45)]
                ]);
            }
}

// Standard 45-deg Teardrop Hole along X axis
module teardrop_hole_x(d = 6.0, len = 40.0) {
    rotate([0, 0, 90])
        teardrop_hole_y(d = d, len = len);
}

// 6x2mm Anti-Elephant-Foot Magnet Pocket (0.6mm 45-deg entry bevel at Z = 0)
module gridfinity_magnet_pocket(dia = 6.15, depth = 2.3) {
    union() {
        translate([0, 0, -eps])
            cylinder(d1 = dia + 1.2, d2 = dia, h = 0.6 + eps);
        translate([0, 0, 0.58])
            cylinder(d = dia, h = depth - 0.58 + eps);
    }
}

// Authentic 42mm Gridfinity 3-stage 45-deg self-aligning base foot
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

module gridfinity_base_grid(gx, gy) {
    start_x = -((gx - 1) * grid_pitch) / 2;
    start_y = -((gy - 1) * grid_pitch) / 2;
    for (ix = [0 : gx - 1]) {
        for (iy = [0 : gy - 1]) {
            translate([start_x + ix * grid_pitch, start_y + iy * grid_pitch, 0])
                gridfinity_single_foot();
        }
    }
}

// Corner magnet cutouts (outer perimeter corners avoid counterweight bay collision)
module base_magnet_cutouts(gx, gy) {
    start_x = -((gx - 1) * grid_pitch) / 2;
    start_y = -((gy - 1) * grid_pitch) / 2;
    for (ix = [0 : gx - 1]) {
        for (iy = [0 : gy - 1]) {
            cx = start_x + ix * grid_pitch;
            cy = start_y + iy * grid_pitch;
            for (sx = [-13.0, 13.0]) {
                for (sy = [-13.0, 13.0]) {
                    px = cx + sx;
                    py = cy + sy;
                    // Skip pockets that overlap the central counterweight cavity
                    in_cav_zone = enable_weight_cavity &&
                                  (abs(px - tower_center_x) < cav_w / 2 + 4.5) &&
                                  (abs(py - tower_center_y) < cav_d / 2 + 4.5);
                    if (!in_cav_zone) {
                        translate([px, py, 0])
                            gridfinity_magnet_pocket(dia = safe_magnet_dia, depth = 2.3);
                    }
                }
            }
        }
    }
}

// ============================================================================
//  MagSafe Leaning Cradle Tower (Strictly <= 35 deg lean -> 0 Supports!)
// ============================================================================
module magsafe_tower_solid() {
    face_r = safe_puck_dia / 2 + 5.2;
    translate([tower_center_x, tower_center_y, 0]) {
        hull() {
            // Solid plinth anchor inside base deck
            translate([0, 4.0, base_deck_h - 4.0])
                linear_extrude(height = 4.0)
                    rounded_rect_2d(tower_w, 56.0, 5.0);

            // Angled circular MagSafe head cradle
            translate([0, 2.0, puck_center_z])
                rotate([90 - safe_angle, 0, 0])
                    translate([0, 0, 0])
                        rotate([90, 0, 0])
                            cylinder(r = face_r, h = safe_puck_depth + 11.5, center = true);
        }
    }
}

module magsafe_tower_cutouts() {
    puck_r = safe_puck_dia / 2;
    head_half_t = (safe_puck_depth + 11.5) / 2;

    translate([tower_center_x, tower_center_y, 0]) {
        // Local frame aligned with the tilted MagSafe charging face
        translate([0, 2.0, puck_center_z])
            rotate([90 - safe_angle, 0, 0])
                rotate([90, 0, 0]) {
                    // 1. Main MagSafe puck pocket (front face is at -Z in local frame -> facing -Y front)
                    translate([0, 0, -head_half_t - eps])
                        cylinder(r = puck_r, h = safe_puck_depth + eps);

                    // 2. Front entry 0.6mm 45-deg chamfer (clean snap-in, zero sharp lip)
                    translate([0, 0, -head_half_t - eps])
                        cylinder(r1 = puck_r + 0.6, r2 = puck_r, h = 0.6 + eps);

                    // 3. Rear thumb-eject teardrop cutout (push puck out easily without tools)
                    translate([0, 0, -head_half_t + safe_puck_depth - 0.5])
                        cylinder(d = 16.0, h = 16.0);

                    // 4. Lower vertical cable exit slot from puck rim into internal duct
                    translate([-safe_cable_dia / 2, -puck_r - 12.0, -head_half_t - eps])
                        cube([safe_cable_dia, 15.0, safe_puck_depth + 6.5]);

                    // 5. Labyrinth cord-retention pinch channel behind puck pocket
                    translate([0, -puck_r + 2.0, -head_half_t + safe_puck_depth + 1.5])
                        rotate([0, 90, 0])
                            cylinder(d = safe_cable_dia + 0.6, h = 14.0, center = true);
                }

        // 6. Vertical internal cable drop chute from tilted cradle down to base rear
        translate([0, 9.0, base_deck_h + 14.0])
            rotate([16, 0, 0])
                cylinder(d = safe_cable_dia + 2.4, h = 42.0, center = true);

        // 7. 45-deg Teardrop horizontal cable routing tunnel out the rear (+Y face)
        translate([0, outer_d / 4 + 4.0, base_deck_h - 4.5])
            teardrop_hole_y(d = safe_cable_dia + 2.4, len = outer_d / 2 + 12.0);
    }
}

// ============================================================================
//  Creator Side-Tray Cutouts (Right 1x2 Module when grid_x == 3)
// ============================================================================
module creator_side_tray_cutouts() {
    if (safe_gx == 3) {
        translate([tray_center_x, 0, 0]) {
            if (side_tray_mode == "AirPods_Watch") {
                // Front AirPods Pro / Wireless Earbuds beveled pocket
                translate([0, -18.5, base_deck_h - 9.5])
                    hull() {
                        linear_extrude(height = 0.1)
                            rounded_rect_2d(29.0, 32.0, 4.0);
                        translate([0, 0, 9.6])
                            linear_extrude(height = 0.1)
                                rounded_rect_2d(31.4, 34.4, 5.0);
                    }
                // Rear round Watch / ring / key valet dish (45-deg chamfered walls)
                translate([0, 19.5, base_deck_h - 7.5])
                    cylinder(d1 = 27.0, d2 = 33.0, h = 7.6);
            } else if (side_tray_mode == "SD_USB_Creator") {
                // 3x Full-size SD card slots (25.0 x 2.8 x 11mm)
                for (i = [-1 : 1]) {
                    translate([0, -26.0 + i * 7.5, base_deck_h - 11.0]) {
                        cube([25.2, 2.8, 12.0], center = true);
                        translate([0, 0, 5.5])
                            hull() {
                                cube([25.2, 2.8, 0.2], center = true);
                                translate([0, 0, 1.0])
                                    cube([26.8, 4.4, 0.2], center = true);
                            }
                    }
                }
                // 3x MicroSD slots (12.0 x 1.6 x 9mm)
                for (i = [-1 : 1]) {
                    translate([-7.5 + i * 7.5, -2.0, base_deck_h - 9.0])
                        cube([2.0, 12.2, 10.0], center = true);
                }
                // 2x USB-A / USB-C Flash Drive / Dongle vertical slots
                for (sy = [14.5, 28.0]) {
                    translate([0, sy, base_deck_h - 12.0])
                        hull() {
                            linear_extrude(height = 0.1)
                                rounded_rect_2d(18.5, 9.2, 1.5);
                            translate([0, 0, 12.2])
                                linear_extrude(height = 0.1)
                                    rounded_rect_2d(20.1, 10.8, 2.0);
                        }
                }
            } else {
                // "Pen_StickyNote": Dual angled stylus/pen wells + rear card/note slot
                for (sx = [-8.5, 8.5]) {
                    translate([sx, -20.0, base_deck_h - 12.5])
                        cylinder(d1 = 11.6, d2 = 13.0, h = 13.0);
                }
                // Sticky note / business card / MagSafe wallet angled slot
                translate([0, 14.0, base_deck_h - 10.5])
                    hull() {
                        linear_extrude(height = 0.1)
                            rounded_rect_2d(29.0, 32.0, 2.0);
                        translate([0, 0, 10.6])
                            linear_extrude(height = 0.1)
                                rounded_rect_2d(31.4, 34.4, 3.0);
                    }
            }
        }
    }
}

// ============================================================================
//  Hidden Counterweight Bay & 45-deg Dovetail Slide-In Hatch
// ============================================================================
module counterweight_cavity_cutout() {
    if (enable_weight_cavity) {
        translate([tower_center_x, tower_center_y, 0]) {
            // Two side-by-side 25.2mm coin/M8-nut cylinders (fits 12-16 US Quarters!)
            for (sx = [-13.2, 13.2]) {
                translate([sx, 0, hatch_t - eps])
                    cylinder(d = 25.4, h = cav_h);
            }
            // Connecting bridge pocket between coin wells
            translate([0, 0, hatch_t + cav_h / 2 - eps])
                cube([26.4, 18.0, cav_h], center = true);

            // 45-deg dovetail hatch channel open to Z = 0
            hull() {
                translate([0, 0, -eps])
                    linear_extrude(height = 0.05)
                        rounded_rect_2d(cav_w, cav_d, 3.0);
                translate([0, 0, hatch_t + 0.1])
                    linear_extrude(height = 0.05)
                        rounded_rect_2d(cav_w + 2.4, cav_d + 2.4, 3.0);
            }
        }
    }
}

module counterweight_hatch_plate() {
    w = cav_w - 2 * safe_hatch_clr;
    d = cav_d - 2 * safe_hatch_clr;
    // Prints flat on Z = 0 with 45-deg self-locking beveled perimeter + thumb pry notch
    difference() {
        hull() {
            linear_extrude(height = 0.05)
                rounded_rect_2d(w, d, 2.6);
            translate([0, 0, hatch_t - 0.15])
                linear_extrude(height = 0.05)
                    rounded_rect_2d(w + 1.8, d + 1.8, 2.6);
        }
        // 0.6mm debossed instruction mark on bottom face
        translate([0, 0, -eps])
            linear_extrude(height = 0.6 + eps)
                mirror([1, 0, 0])
                    text("WEIGHTS", size = 5.0, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
    }
}

// ============================================================================
//  Complete Command Dock Assembly
// ============================================================================
module creator_command_dock() {
    difference() {
        union() {
            // 1. Base Plinth (42mm Gridfinity feet OR chamfered standalone flat base)
            if (use_gridfinity_base) {
                gridfinity_base_grid(safe_gx, safe_gy);
                translate([0, 0, foot_h - eps])
                    linear_extrude(height = base_deck_h - foot_h - 1.2 + eps)
                        rounded_rect_2d(outer_w, outer_d, outer_r);
            } else {
                // Standalone desk mode with 1.0mm 45-deg bottom chamfer
                hull() {
                    linear_extrude(height = 0.05)
                        rounded_rect_2d(outer_w - 2.0, outer_d - 2.0, outer_r);
                    translate([0, 0, 1.0])
                        linear_extrude(height = 0.05)
                            rounded_rect_2d(outer_w, outer_d, outer_r);
                }
                translate([0, 0, 1.0 - eps])
                    linear_extrude(height = base_deck_h - 2.2 + eps)
                        rounded_rect_2d(outer_w, outer_d, outer_r);
            }

            // Top 1.2mm 45-deg chamfered deck crown
            hull() {
                translate([0, 0, base_deck_h - 1.25])
                    linear_extrude(height = 0.05)
                        rounded_rect_2d(outer_w, outer_d, outer_r);
                translate([0, 0, base_deck_h - 0.05])
                    linear_extrude(height = 0.05)
                        rounded_rect_2d(outer_w - 2.4, outer_d - 2.4, outer_r);
            }

            // 2. MagSafe Tilted Tower Body
            magsafe_tower_solid();
        }

        // Subtract MagSafe pocket, eject hole & 45-deg teardrop cable channels
        magsafe_tower_cutouts();

        // Subtract right-hand creator utility tray
        creator_side_tray_cutouts();

        // Subtract hidden bottom counterweight cavity
        counterweight_cavity_cutout();

        // Subtract anti-elephant-foot 6x2mm Gridfinity magnet pockets
        if (enable_magnet_holes && use_gridfinity_base) {
            base_magnet_cutouts(safe_gx, safe_gy);
        }

        // Minimal 0.6mm debossed studio mark on front bevel plinth
        translate([tower_center_x, -outer_d / 2 + 0.55, base_deck_h / 2 + 1.5])
            rotate([90, 0, 0])
                linear_extrude(height = 0.8)
                    text("LAABE", size = 4.2, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
    }
}

// ============================================================================
//  Master Render Router (A1 mini 180x180mm Single-Plate Ready)
// ============================================================================
if (render_mode == "dock_body") {
    creator_command_dock();
} else if (render_mode == "weight_hatch") {
    counterweight_hatch_plate();
} else {
    // "all_parts_plate": Dock + optional slide-in counterweight hatch within 126 x 122 mm
    creator_command_dock();
    if (enable_weight_cavity) {
        translate([0, outer_d / 2 + cav_d / 2 + 10.0, 0])
            counterweight_hatch_plate();
    }
}
