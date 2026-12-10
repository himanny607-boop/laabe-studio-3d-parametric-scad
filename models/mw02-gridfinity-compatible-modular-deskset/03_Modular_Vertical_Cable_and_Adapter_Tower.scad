/*
 * ============================================================================
 *  Laabe Studio — Modular Vertical GaN Adapter & Cable Tower (Gridfinity 2x2)
 * ============================================================================
 *  Model ID      : MW02-03
 *  Series        : MW02_Gridfinity_Compatible_Modular_DeskSet
 *  Author        : Laabe Studio (QuanTong Master Inc)
 *  Compatibility : Optional 2x2 42mm Gridfinity Base (83.5 x 83.5mm) OR Flat Desk Base
 *  Printability  : 100% Support-Free FDM (all vents & cable cutouts <= 45 deg)
 *  Highlights    : Dual adjustable vertical bays for 65W-140W GaN bricks +
 *                  45-deg passive thermal convection louvers + 4x integrated
 *                  keyhole USB-C cable anchor posts on the outer flanks
 * ============================================================================
 */

/* [Base Style & Gridfinity Integration] */
// Enable standard 42mm 2x2 Gridfinity base feet (disable for flat weighted desk base)
use_gridfinity_base = true;
// Include 6x2mm bottom magnet holes (when Gridfinity base is enabled)
enable_magnet_holes = true;
// Overall tower height in mm
tower_height = 68.0; // [48:2:96]

/* [Dual GaN Power Adapter Bays (mm)] */
// Bay 1 (Front) width along Y — fits 100W-140W GaN chargers (e.g. Anker/UGREEN/Apple)
bay1_thickness = 33.0; // [24:0.5:42]
// Bay 2 (Rear) width along Y — fits 65W-100W GaN chargers or USB hub bricks
bay2_thickness = 29.0; // [20:0.5:40]
// Shared bay length along X (interior length)
bay_length = 69.0; // [50:1:76]
// Divider wall thickness between Bay 1 and Bay 2 (mm)
divider_wall = 3.2; // [2.4:0.2:6.0]
// Add 45-degree diamond thermal ventilation windows on both side walls
enable_cooling_vents = true;

/* [Integrated Side USB-C Cable Anchors] */
// Enable 4 snap-in cable anchor channels along the outer front/back faces
enable_cable_anchors = true;
// Braided USB-C cable diameter (mm)
cable_diameter = 4.6; // [3.2:0.2:6.5]
// Snap-in retention gap (should be ~0.8mm narrower than cable_diameter)
cable_mouth_gap = 3.7; // [2.6:0.2:5.5]

/* [Constants & Quality] */
grid_pitch = 42.0;
grid_clearance = 0.5;
$fn = 48;

// ---- Derived Dimensions ----
outer_w = 2 * grid_pitch - grid_clearance; // 83.5mm
outer_d = 2 * grid_pitch - grid_clearance; // 83.5mm
outer_r = 3.75;
foot_h  = 4.75;
floor_z = use_gridfinity_base ? 7.2 : 5.0;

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

module gridfinity_2x2_base() {
    for (ix = [-0.5, 0.5]) {
        for (iy = [-0.5, 0.5]) {
            translate([ix * grid_pitch, iy * grid_pitch, 0])
                gridfinity_single_foot();
        }
    }
}

module magnet_cutouts_2x2() {
    for (ix = [-0.5, 0.5]) {
        for (iy = [-0.5, 0.5]) {
            cx = ix * grid_pitch;
            cy = iy * grid_pitch;
            for (sx = [-13.0, 13.0]) {
                for (sy = [-13.0, 13.0]) {
                    translate([cx + sx, cy + sy, -0.05])
                        cylinder(h = 2.45, d = 6.5);
                }
            }
        }
    }
}

module cable_anchor_tab(dir_y) {
    // Support-free external cable clip lug protruding 7.5mm from outer Y wall
    // Bottom ramps up at 45 degrees so zero supports are ever required!
    lug_w = 12.5;
    lug_d = 7.8;
    lug_h = 18.0;
    base_z = tower_height - lug_h - 4.0;

    translate([0, dir_y * (outer_d / 2 - 0.5), base_z]) {
        difference() {
            // Self-supporting 45-degree chamfered bracket block
            hull() {
                // Flush anchor footprint on tower wall
                translate([0, 0, -lug_d])
                    cube([lug_w, 0.6, lug_h + lug_d], center = false);
                // Protruding main clip body
                translate([0, dir_y > 0 ? 0 : -lug_d, 0])
                    cube([lug_w, lug_d, lug_h], center = false);
            }
            // Keyhole vertical cable bore
            bore_y = dir_y > 0 ? (lug_d - cable_diameter / 2 - 1.4) : -(lug_d - cable_diameter / 2 - 1.4);
            translate([lug_w / 2, bore_y, -1.0])
                cylinder(h = lug_h + 2.5, d = cable_diameter);
            // Front snap-in entry slit
            translate([lug_w / 2 - cable_mouth_gap / 2, dir_y > 0 ? bore_y : -lug_d - 1.0, -1.0])
                cube([cable_mouth_gap, lug_d + 1.5, lug_h + 2.5]);
        }
    }
}

module cooling_diamond_vent(cx, cy, cz, size) {
    // 45-degree rotated square cutout -> prints cleanly with zero supports
    translate([cx, cy, cz])
        rotate([90, 0, 0])
            rotate([0, 0, 45])
                cube([size, size, outer_d + 12], center = true);
}

module vertical_gan_and_cable_tower() {
    // Clamp bay thicknesses safely within 83.5mm outer depth
    min_outer_wall = 3.2;
    avail_d = outer_d - 2 * min_outer_wall - divider_wall;
    scale_f = (bay1_thickness + bay2_thickness > avail_d)
              ? avail_d / (bay1_thickness + bay2_thickness) : 1.0;
    b1_t = bay1_thickness * scale_f;
    b2_t = bay2_thickness * scale_f;
    safe_len = min(bay_length, outer_w - 2 * min_outer_wall);

    // Center both bays symmetrically along Y
    used_d = b1_t + divider_wall + b2_t;
    b1_cy = -used_d / 2 + b1_t / 2;
    b2_cy =  used_d / 2 - b2_t / 2;

    difference() {
        union() {
            if (use_gridfinity_base) {
                gridfinity_2x2_base();
                translate([0, 0, foot_h - 0.02])
                    linear_extrude(height = tower_height - foot_h + 0.02)
                        rounded_rect_2d(outer_w, outer_d, outer_r);
            } else {
                // Clean chamfered flat desk base
                hull() {
                    linear_extrude(height = 0.02)
                        rounded_rect_2d(outer_w - 2.4, outer_d - 2.4, max(1.5, outer_r - 1.2));
                    translate([0, 0, 1.2])
                        linear_extrude(height = 0.02)
                            rounded_rect_2d(outer_w, outer_d, outer_r);
                }
                translate([0, 0, 1.18])
                    linear_extrude(height = tower_height - 1.18)
                        rounded_rect_2d(outer_w, outer_d, outer_r);
            }

            // 4x Integrated external USB-C cable anchor lugs (2 front, 2 rear)
            if (enable_cable_anchors) {
                for (ox = [-26.0, 13.5]) {
                    translate([ox, 0, 0]) cable_anchor_tab(1);
                    translate([ox, 0, 0]) cable_anchor_tab(-1);
                }
            }
        }

        // Optional Gridfinity 6x2mm magnet holes
        if (use_gridfinity_base && enable_magnet_holes) {
            magnet_cutouts_2x2();
        }

        // Bay 1 (Front GaN Charger Bay) + top 45-deg insertion chamfer
        translate([0, b1_cy, floor_z])
            linear_extrude(height = tower_height - floor_z + 0.2)
                rounded_rect_2d(safe_len, b1_t, 2.5);
        hull() {
            translate([0, b1_cy, tower_height - 1.6])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(safe_len, b1_t, 2.5);
            translate([0, b1_cy, tower_height + 0.1])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(safe_len + 3.0, b1_t + 3.0, 3.2);
        }

        // Bay 2 (Rear GaN Charger / Hub Bay) + top 45-deg insertion chamfer
        translate([0, b2_cy, floor_z])
            linear_extrude(height = tower_height - floor_z + 0.2)
                rounded_rect_2d(safe_len, b2_t, 2.5);
        hull() {
            translate([0, b2_cy, tower_height - 1.6])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(safe_len, b2_t, 2.5);
            translate([0, b2_cy, tower_height + 0.1])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(safe_len + 3.0, b2_t + 3.0, 3.2);
        }

        // Side pass-through power cord exit windows on left/right walls (45-deg arched top)
        for (by = [b1_cy, b2_cy]) {
            slot_w = min(14.0, min(b1_t, b2_t) * 0.55);
            // Open top-down cable exit channels on X sides so AC/USB-C cords route freely
            translate([0, by, tower_height - 26.0])
                cube([outer_w + 4, slot_w, 28.0], center = true);
            // 45-deg bottom V-notch at end of cable exit channel (zero-support)
            translate([0, by, tower_height - 40.0])
                rotate([0, 90, 0])
                    rotate([0, 0, 45])
                        cube([slot_w * 0.707, slot_w * 0.707, outer_w + 4], center = true);
        }

        // Passive thermal convection diamond vents on front & rear faces (100% support-free)
        if (enable_cooling_vents) {
            vent_z1 = floor_z + (tower_height - floor_z) * 0.34;
            vent_z2 = floor_z + (tower_height - floor_z) * 0.68;
            for (vx = [-21.0, 0.0, 21.0]) {
                cooling_diamond_vent(vx, 0, vent_z1, 9.2);
            }
            for (vx = [-10.5, 10.5]) {
                cooling_diamond_vent(vx, 0, vent_z2, 9.2);
            }
        }
    }
}

vertical_gan_and_cable_tower();
