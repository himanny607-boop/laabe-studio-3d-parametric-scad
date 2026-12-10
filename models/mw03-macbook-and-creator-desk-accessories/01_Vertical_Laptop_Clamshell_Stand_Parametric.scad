// ============================================================================
// Laabe Studio — MW03 Model 01: Vertical Laptop Clamshell Cooling Stand
// 100% Parametric & 100% Support-Free (All overhangs <= 45 deg, flat on Z=0)
// Compatible with MakerWorld Parametric Model Maker & OpenSCAD 2021+
// ============================================================================

/* [Laptop Fit Dimensions] */
// Laptop thickness including optional sleeve/case (mm). MacBook Air ~12mm, Pro 14/16 ~16-18mm.
laptop_thickness = 16.5; // [12.0:0.5:24.0]
// Extra side clearance for felt/silicone liner or effortless slide-in (mm)
slot_clearance = 1.2; // [0.4:0.2:3.0]
// Overall length along the laptop spine (mm)
stand_length = 165; // [120:5:220]
// Overall cradle wall height (mm)
stand_height = 58; // [42:2:76]

/* [Base Stability & Cooling] */
// Overall base width (mm) — wider base increases anti-tip stability
base_width = 78; // [64:2:104]
// Wall thickness at top cradle lips (mm)
wall_thickness = 8.0; // [6.0:0.5:12.0]
// Bottom floor thickness under laptop spine (mm)
base_floor_height = 10.0; // [8.0:1.0:16.0]
// Enable 45-degree self-supporting diamond cooling vents along side walls
enable_cooling_vents = true;
// Number of diamond vents per side
vent_count = 5; // [3:1:7]

/* [Silicone Feet & Chamfers] */
// Enable recessed bottom pockets for round silicone anti-slip pads
enable_foot_recesses = true;
// Round silicone foot diameter (mm, standard 10mm or 12mm bumper dots)
foot_diameter = 12.4; // [8.0:0.4:16.0]
// Silicone foot pocket depth (mm)
foot_depth = 1.2; // [0.6:0.2:2.0]
// Top entry chamfer for scratch-free laptop insertion (45 deg)
entry_chamfer = 2.5; // [1.0:0.5:4.0]

/* [Resolution] */
$fn = 64;

// --- Derived engineering constants ---
slot_w = laptop_thickness + slot_clearance;
top_outer_w = max(slot_w + wall_thickness * 2, 34);
actual_base_w = max(base_width, top_outer_w + 20);
// Guarantee side outer taper angle is steeper than 45 deg from horizontal (always support-free)
half_base = actual_base_w / 2;
half_top = top_outer_w / 2;
half_slot = slot_w / 2;

module rounded_bar_profile(w_bot, w_top, h, r_edge) {
    // Symmetric trapezoidal cross-section with generous base flare (prints flat on Z=0)
    hull() {
        translate([-w_bot/2 + r_edge, r_edge]) circle(r = r_edge);
        translate([ w_bot/2 - r_edge, r_edge]) circle(r = r_edge);
        translate([-w_top/2 + r_edge, h - r_edge]) circle(r = r_edge);
        translate([ w_top/2 - r_edge, h - r_edge]) circle(r = r_edge);
    }
}

module main_body() {
    // Extrude trapezoidal cradle profile along Y (length), then center on X/Y with bottom at Z=0
    rotate([90, 0, 0])
        translate([0, 0, -stand_length/2])
            linear_extrude(height = stand_length, convexity = 6)
                rounded_bar_profile(actual_base_w, top_outer_w, stand_height, 3.0);
}

module laptop_slot_cutout() {
    // Main slot with 45-degree top entry lead-in and 45-degree bottom corner relief
    // Prevents scratching aluminum anodized chassis and clears hinge edges
    slot_h = stand_height - base_floor_height + 2;
    c = entry_chamfer;
    b_ch = 2.0; // bottom inner corner bevel
    rotate([90, 0, 0])
        translate([0, base_floor_height, -stand_length/2 - 1])
            linear_extrude(height = stand_length + 2, convexity = 6)
                polygon(points = [
                    [-half_slot + b_ch, 0],
                    [ half_slot - b_ch, 0],
                    [ half_slot, b_ch],
                    [ half_slot, slot_h - c - 2],
                    [ half_slot + c, slot_h],
                    [-half_slot - c, slot_h],
                    [-half_slot, slot_h - c - 2],
                    [-half_slot, b_ch]
                ]);
}

module longitudinal_airflow_channel() {
    // Under-spine convection trough running along the full stand length (45 deg V-trough)
    ch_w = min(slot_w * 0.55, 10.0);
    ch_d = 3.0;
    rotate([90, 0, 0])
        translate([0, base_floor_height, -stand_length/2 - 1])
            linear_extrude(height = stand_length + 2)
                polygon(points = [
                    [-ch_w/2, 0.5],
                    [ ch_w/2, 0.5],
                    [ 0, -ch_d]
                ]);
}

module diamond_cooling_vents() {
    // 45-degree rotated square (diamond) openings through both walls — 100% support-free!
    if (enable_cooling_vents) {
        usable_len = stand_length - 36;
        spacing = usable_len / max(vent_count - 1, 1);
        vent_diag = min(14.0, (stand_height - base_floor_height) * 0.36);
        vent_z = base_floor_height + (stand_height - base_floor_height) * 0.48;
        for (i = [0 : vent_count - 1]) {
            y_pos = (vent_count == 1) ? 0 : (-usable_len/2 + i * spacing);
            translate([0, y_pos, vent_z])
                rotate([0, 90, 0])
                    rotate([0, 0, 45])
                        cube([vent_diag, vent_diag, actual_base_w + 4], center = true);
        }
    }
}

module end_chamfer_trims() {
    // Clean 45-degree front/rear outer end bevels for refined industrial look
    bevel = 4.0;
    for (sy = [-1, 1]) {
        translate([0, sy * (stand_length/2), stand_height])
            rotate([sy * 45, 0, 0])
                cube([actual_base_w + 6, bevel * 2, bevel * 2], center = true);
    }
}

module silicone_foot_recesses() {
    if (enable_foot_recesses) {
        x_off = actual_base_w / 2 - foot_diameter * 0.72;
        y_off = stand_length / 2 - foot_diameter * 0.95;
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * x_off, sy * y_off, -0.05])
                cylinder(h = foot_depth + 0.05, d = foot_diameter);
        }
    }
}

module vertical_laptop_stand() {
    difference() {
        main_body();
        laptop_slot_cutout();
        longitudinal_airflow_channel();
        diamond_cooling_vents();
        end_chamfer_trims();
        silicone_foot_recesses();
    }
}

// Render ready to slice flat on Z=0
vertical_laptop_stand();
