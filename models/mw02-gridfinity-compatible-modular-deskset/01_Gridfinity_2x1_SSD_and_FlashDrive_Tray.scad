/*
 * ============================================================================
 *  Laabe Studio — Gridfinity 2x1 Portable SSD & Flash Drive Tray (Parametric)
 * ============================================================================
 *  Model ID      : MW02-01
 *  Series        : MW02_Gridfinity_Compatible_Modular_DeskSet
 *  Author        : Laabe Studio (QuanTong Master Inc)
 *  Compatibility : Standard 42mm Gridfinity Baseplates (2x1 units = 83.5 x 41.5mm)
 *  Printability  : 100% Support-Free FDM (flat on Z = 0, all overhangs <= 45 deg)
 *  Default Fit   : Portable NVMe SSDs (Lexar SL500/SL600/SL200, Samsung T7,
 *                  SanDisk Extreme) + 2x USB-A Flash Drives + 1x USB-C Adapter
 * ============================================================================
 */

/* [Gridfinity Standard Parameters] */
// Grid units along X axis (default 2 = 84mm pitch)
grid_x = 2; // [2:1:4]
// Grid units along Y axis (default 1 = 42mm pitch)
grid_y = 1; // [1:1:2]
// Total body height above Z=0 in mm (standard Gridfinity 6U = 42mm)
total_height = 42.0; // [28:1:65]
// Include bottom 6x2mm magnet holes in each 42mm base foot
enable_magnet_holes = true;
// Include top chamfered lead-in on every storage bay
enable_top_chamfer = true;

/* [Portable SSD Bay Dimensions (mm)] */
// Main SSD bay width along X (add +1.0mm clearance to your SSD width)
ssd_width = 56.5; // [42:0.5:95]
// Main SSD bay thickness along Y (Lexar SL500/SL600 ~8-11mm + clearance)
ssd_thickness = 13.5; // [8:0.5:26]
// Depth of SSD bay from top surface down (mm)
ssd_depth = 33.0; // [20:1:55]
// Add front finger-scoop notch for effortless one-handed SSD removal
enable_finger_scoop = true;
// Width of front finger scoop (mm)
scoop_width = 24.0; // [14:1:36]

/* [USB Flash Drive & Dongle Slots (mm)] */
// Width of each USB-A flash drive slot (along Y)
usba_width = 16.5; // [12:0.5:22]
// Thickness of each USB-A flash drive slot (along X)
usba_thickness = 8.8; // [6:0.2:14]
// Depth of USB-A slots (mm)
usba_depth = 28.0; // [15:1:45]
// Width of compact USB-C / micro-adapter slot (along Y)
usbc_width = 13.0; // [9:0.5:18]
// Thickness of USB-C slot (along X)
usbc_thickness = 6.8; // [5:0.2:11]
// Depth of USB-C slot (mm)
usbc_depth = 22.0; // [12:1:35]

/* [Printer Tolerance & Mesh Quality] */
// Standard Gridfinity pitch (do not alter unless using custom grid)
grid_pitch = 42.0;
// Gridfinity XY outer clearance (standard = 0.5mm)
grid_clearance = 0.5;
// Curve smoothness ($fn)
$fn = 48;

// ---- Derived Constants ----
outer_w = grid_x * grid_pitch - grid_clearance;
outer_d = grid_y * grid_pitch - grid_clearance;
outer_r = 3.75;
foot_h  = 4.75;
floor_z = 6.0;

// ---- Helper Modules ----
module rounded_rect_2d(w, d, r) {
    rr = min(r, min(w, d) / 2 - 0.01);
    offset(r = rr)
        square([w - 2 * rr, d - 2 * rr], center = true);
}

module gridfinity_single_foot() {
    // Authentic 42mm Gridfinity 3-stage chamfered base foot (total height = 4.75mm)
    // Stage 1: Z=0.00 -> 0.80 (45 deg bevel from 35.6mm to 37.2mm)
    hull() {
        linear_extrude(height = 0.02)
            rounded_rect_2d(35.6, 35.6, 0.8);
        translate([0, 0, 0.80])
            linear_extrude(height = 0.02)
                rounded_rect_2d(37.2, 37.2, 1.6);
    }
    // Stage 2: Z=0.80 -> 2.60 (vertical alignment wall 37.2mm)
    translate([0, 0, 0.80])
        linear_extrude(height = 1.80)
            rounded_rect_2d(37.2, 37.2, 1.6);
    // Stage 3: Z=2.60 -> 4.75 (45 deg flare from 37.2mm to 41.5mm)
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

module magnet_cutouts(gx, gy) {
    start_x = -((gx - 1) * grid_pitch) / 2;
    start_y = -((gy - 1) * grid_pitch) / 2;
    for (ix = [0 : gx - 1]) {
        for (iy = [0 : gy - 1]) {
            cx = start_x + ix * grid_pitch;
            cy = start_y + iy * grid_pitch;
            for (sx = [-13.0, 13.0]) {
                for (sy = [-13.0, 13.0]) {
                    translate([cx + sx, cy + sy, -0.05])
                        cylinder(h = 2.45, d = 6.5);
                }
            }
        }
    }
}

module chamfered_pocket(w, d, depth, r_corner, top_z) {
    actual_depth = min(depth, top_z - floor_z);
    chamfer = enable_top_chamfer ? 1.4 : 0.0;
    // Main vertical pocket
    translate([0, 0, top_z - actual_depth])
        linear_extrude(height = actual_depth + 0.1)
            rounded_rect_2d(w, d, r_corner);
    // 45-degree top entry lead-in chamfer (prevents scratching anodized SSD shells)
    if (chamfer > 0) {
        hull() {
            translate([0, 0, top_z - chamfer])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(w, d, r_corner);
            translate([0, 0, top_z + 0.05])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(w + 2 * chamfer, d + 2 * chamfer, r_corner + chamfer * 0.5);
        }
    }
}

// ---- Main Assembly ----
module ssd_and_flash_tray() {
    // Calculate balanced bay layout inside outer_w x outer_d
    wall_margin = 3.2;
    safe_ssd_w = min(ssd_width, outer_w - 24.0);
    safe_ssd_t = min(ssd_thickness, outer_d - 2 * wall_margin);

    ssd_cx = -outer_w / 2 + wall_margin + safe_ssd_w / 2;
    ssd_cy = 0;

    // Right-hand side dedicated to 2x USB-A drives + 1x USB-C dongle
    right_zone_left = ssd_cx + safe_ssd_w / 2 + 2.6;
    right_zone_right = outer_w / 2 - wall_margin;
    right_zone_cx = (right_zone_left + right_zone_right) / 2;

    difference() {
        union() {
            // Standard 42mm Gridfinity base feet
            gridfinity_base_grid(grid_x, grid_y);
            // Main monolithic tray body
            translate([0, 0, foot_h - 0.02])
                linear_extrude(height = total_height - foot_h + 0.02)
                    rounded_rect_2d(outer_w, outer_d, outer_r);
        }

        // Optional 6x2mm bottom magnet sockets
        if (enable_magnet_holes) {
            magnet_cutouts(grid_x, grid_y);
        }

        // 1. Primary Portable SSD Bay (fits Lexar SL500/SL600/T7/etc.)
        translate([ssd_cx, ssd_cy, 0])
            chamfered_pocket(safe_ssd_w, safe_ssd_t, ssd_depth, 2.2, total_height);

        // Micro airflow / dust-drain channels at bottom of SSD bay
        ssd_floor_z = max(floor_z, total_height - ssd_depth);
        for (ox = [-safe_ssd_w * 0.25, 0, safe_ssd_w * 0.25]) {
            translate([ssd_cx + ox, ssd_cy, ssd_floor_z - 1.2])
                linear_extrude(height = 1.5)
                    rounded_rect_2d(3.2, safe_ssd_t - 3.0, 1.0);
        }

        // Front & Rear ergonomic finger-scoop notch for easy SSD grip
        if (enable_finger_scoop) {
            scoop_r = min(scoop_width / 2, (total_height - floor_z) * 0.42);
            translate([ssd_cx, 0, total_height - scoop_r * 0.65])
                rotate([90, 0, 0])
                    cylinder(h = outer_d + 2, r = scoop_r, center = true);
            translate([ssd_cx, 0, total_height - scoop_r * 0.65])
                cube([scoop_r * 2, outer_d + 2, scoop_r * 1.4], center = true);
        }

        // 2. Two USB-A Flash Drive Slots (arranged cleanly in right zone)
        if (right_zone_right - right_zone_left >= usba_thickness + 1.0) {
            // Front USB-A slot
            translate([right_zone_cx, -outer_d * 0.23, 0])
                chamfered_pocket(
                    min(usba_thickness, right_zone_right - right_zone_left),
                    min(usba_width, outer_d * 0.42),
                    usba_depth,
                    1.4,
                    total_height
                );
            // Rear USB-A / USB-C combo slot
            translate([right_zone_cx, outer_d * 0.23, 0])
                chamfered_pocket(
                    min(usba_thickness, right_zone_right - right_zone_left),
                    min(usba_width, outer_d * 0.42),
                    usba_depth,
                    1.4,
                    total_height
                );
        }

        // 3. Dedicated Front-Center Secondary USB-C Dongle Slot (if Y depth allows)
        if (outer_d - safe_ssd_t > usbc_thickness + 8.0) {
            translate([ssd_cx, outer_d / 2 - wall_margin - usbc_thickness / 2, 0])
                chamfered_pocket(usbc_width, usbc_thickness, usbc_depth, 1.2, total_height);
        }

        // Subtle recessed branding groove on underside center (zero-support)
        translate([0, 0, -0.05])
            linear_extrude(height = 0.45)
                rounded_rect_2d(18.0, 4.0, 1.2);
    }
}

ssd_and_flash_tray();
