/*
 * ============================================================================
 *  Laabe Studio — Snap-Lock Desk-Edge Cable & Power-Brick Modular System
 * ============================================================================
 *  Model ID      : MW09-01 (LS-SKU-066)
 *  Series        : MW09_SnapLock_DeskEdge_Cable_and_PowerBrick_Modular_System
 *  Author        : Laabe Studio
 *  Website       : https://laabe-studio.pages.dev/
 *  Compatibility : Fits 12-55mm desks (IKEA Linnmon 34mm, Karlby 38mm, Glass
 *                  15mm, Solid Wood 25-50mm) — Zero Screws, Zero Glue, Zero Damage
 *  Printability  : 100% Support-Free FDM; Clamp prints FLAT ON SIDE so continuous
 *                  X-Y perimeter walls carry 100% of bending load (4-6x stronger
 *                  than vertical prints, zero layer-line snapping!).
 *                  Fits Bambu Lab A1 mini (180x180mm) single plate.
 *  Engineering   : Screwless spring C-clamp with anti-slip grip teeth + 45-deg
 *                  rotating anti-drop snap-lock cable barrel + 45-deg dovetail
 *                  modular under-desk ventilated power-brick cradle.
 * ============================================================================
 */

/* [Render & Plate Selection] */
// Select which part(s) to generate (all_parts_plate fits A1 mini 180x180mm)
render_mode = "all_parts_plate"; // [all_parts_plate, desk_clamp_body, rotating_lock_barrel, power_brick_cradle, assembled_preview]

/* [Desk-Edge Screwless C-Clamp (mm)] */
// Exact thickness of your desk edge (IKEA Linnmon=34, Karlby=38, Standard=25)
desk_thickness = 30.0; // [12.0:0.5:55.0]
// Clamp arm reach depth onto desk surface (mm)
clamp_reach = 46.0; // [36.0:2.0:65.0]
// Structural arm thickness (printed in X-Y plane for maximum flex strength)
arm_thickness = 7.5; // [6.0:0.5:11.0]
// Add 1mm internal anti-slip teeth & protective rounded desk lip
enable_antislip_teeth = true;

/* [45-deg Rotating Snap-Lock Cable Slots] */
// Number of cable organizer slots
cable_slots = 5; // [3, 5, 7]
// Cable jacket diameter to hold (5.2mm fits braided USB-C / MagSafe / Lightning)
cable_dia = 5.2; // [3.5:0.1:8.0]
// Rotational clearance between clamp housing & snap-lock barrel (mm)
barrel_clearance = 0.30; // [0.20:0.05:0.50]

/* [Under-Desk Power Brick Modular Cradle (mm)] */
// Power brick width (mm; MacBook 96W~74, 140W~75, Laptop brick~50-85)
brick_width = 76.0; // [40.0:1.0:100.0]
// Power brick height / thickness (mm)
brick_height = 31.0; // [22.0:1.0:55.0]
// Cradle depth along cable axis (clamped <= 150mm for A1 mini single-plate safety)
brick_length = 105.0; // [65.0:5.0:145.0]
// Include 45-deg passive convection diamond cooling vents on cradle walls
enable_cooling_vents = true;
// 45-deg dovetail rail fit clearance (test with MW09-02 5-min chip)
dovetail_clearance = 0.25; // [0.15:0.05:0.45]

/* [Mesh Quality] */
// Curve smoothness ($fn <= 64 keeps MakerWorld Customizer fast)
$fn = 48;

// ============================================================================
//  Defensive Parameter Clamping & Derived Constants
// ============================================================================
eps = 0.02;

safe_desk_t      = min(55.0, max(12.0, desk_thickness));
safe_reach       = min(65.0, max(36.0, clamp_reach));
safe_arm_t       = min(11.0, max(6.0,  arm_thickness));
safe_slots       = (cable_slots <= 3) ? 3 : ((cable_slots >= 7) ? 7 : 5);
safe_cable_dia   = min(8.0,  max(3.5,  cable_dia));
safe_barrel_clr  = min(0.50, max(0.20, barrel_clearance));
safe_dt_clr      = min(0.45, max(0.15, dovetail_clearance));

safe_brick_w     = min(100.0, max(40.0, brick_width));
safe_brick_h     = min(55.0,  max(22.0, brick_height));
safe_brick_l     = min(145.0, max(65.0, brick_length));

// Clamp width along Z (when printed flat on side for continuous X-Y grain!)
slot_pitch       = max(safe_cable_dia + 4.8, 10.5);
clamp_width_z    = max(36.0, safe_slots * slot_pitch + 14.0);

// Rotating barrel geometry
barrel_od        = max(safe_cable_dia + 9.0, 15.0);
barrel_r         = barrel_od / 2;
housing_ir       = barrel_r + safe_barrel_clr;
housing_or       = housing_ir + 3.4;

// Standard 45-deg support-free dovetail rail profile constants
dt_base_w        = 12.0;
dt_top_w         = 18.0;
dt_depth         = 3.0; // Strictly 45-deg sides: (18 - 12)/2 = 3.0mm == dt_depth!

// ============================================================================
//  Helper Modules (Support-Free 45-deg Geometry)
// ============================================================================
module dovetail_2d(clearance = 0) {
    bw = dt_base_w + 2 * clearance;
    tw = dt_top_w + 2 * clearance;
    d  = dt_depth + clearance;
    polygon(points = [
        [-bw / 2, -eps],
        [ bw / 2, -eps],
        [ tw / 2, d],
        [-tw / 2, d]
    ]);
}

// 45-deg Diamond Cooling Vent Cutout (100% zero supports on vertical walls)
module diamond_vent_2d(size = 9.0) {
    rotate([0, 0, 45])
        square([size, size], center = true);
}

// ============================================================================
//  Component 1: Screwless X-Y Grain Spring C-Clamp + Rotating Cable Housing
//  (Prints FLAT ON ITS SIDE on Z = 0 so X-Y perimeters run continuously
//   around the C-bend — ZERO layer-line snapping!)
// ============================================================================
module desk_clamp_profile_2d() {
    spine_x     = 0;
    top_y       = safe_desk_t / 2;
    bot_y       = -safe_desk_t / 2;
    preload     = min(1.4, max(0.6, safe_desk_t * 0.03)); // Gentle spring clamp preload
    arm_back_x  = safe_arm_t;
    outer_r     = 4.2;

    union() {
        // 1. Reinforced vertical spine connecting top & bottom arms (with stress-relief fillets)
        hull() {
            translate([0, top_y + safe_arm_t / 2]) circle(r = safe_arm_t / 2);
            translate([0, bot_y - safe_arm_t / 2]) circle(r = safe_arm_t / 2);
        }

        // 2. Top clamping arm (gently tapered with rounded protective desk lip)
        hull() {
            translate([0, top_y + safe_arm_t / 2]) circle(r = safe_arm_t / 2);
            translate([safe_reach, top_y + safe_arm_t / 2 - preload]) circle(r = safe_arm_t * 0.44);
        }
        // Protective rounded entry nose on top arm
        translate([safe_reach + 1.5, top_y + safe_arm_t * 0.65 - preload])
            circle(r = safe_arm_t * 0.38);

        // 3. Bottom clamping arm (thickened to host the 45-deg modular dovetail rail)
        hull() {
            translate([0, bot_y - safe_arm_t / 2 - 1.2]) circle(r = safe_arm_t / 2 + 1.2);
            translate([safe_reach, bot_y - safe_arm_t / 2 - 1.2 + preload]) circle(r = safe_arm_t * 0.48 + 0.8);
        }

        // 4. Internal stress-relief corner gussets (prevents fatigue cracks at spine root)
        for (sy = [-1, 1]) {
            translate([safe_arm_t * 0.42, sy * (safe_desk_t / 2 - 1.6)])
                rotate([0, 0, 45])
                    square([3.6, 3.6], center = true);
        }

        // 5. Front cylindrical housing for the 45-deg Rotating Snap-Lock Cable Barrel
        translate([-housing_or + 1.5, top_y + safe_arm_t * 0.15])
            circle(r = housing_or);
        // Smooth bridge fairing between barrel housing and clamp spine
        hull() {
            translate([-housing_or + 1.5, top_y + safe_arm_t * 0.15])
                circle(r = housing_or * 0.72);
            translate([0, top_y + safe_arm_t / 2])
                circle(r = safe_arm_t / 2);
            translate([0, top_y - 4.0])
                circle(r = safe_arm_t / 2);
        }
    }
}

module desk_clamp_body() {
    barrel_cx = -housing_or + 1.5;
    barrel_cy = safe_desk_t / 2 + safe_arm_t * 0.15;

    difference() {
        union() {
            // Extrude full C-clamp profile along Z (X-Y layer grain = max flex strength!)
            linear_extrude(height = clamp_width_z, convexity = 6)
                desk_clamp_profile_2d();

            // Optional 1mm anti-slip friction ribs inside top & bottom desk jaws
            if (enable_antislip_teeth) {
                tooth_count = max(4, floor((safe_reach - 14.0) / 6.5));
                for (i = [0 : tooth_count - 1]) {
                    tx = 10.0 + i * 6.5;
                    // Top jaw grip rib
                    translate([tx, safe_desk_t / 2 - 0.15, 2.0])
                        linear_extrude(height = clamp_width_z - 4.0)
                            polygon(points = [[-1.4, 0.4], [1.4, 0.4], [0, -0.75]]);
                    // Bottom jaw grip rib
                    translate([tx, -safe_desk_t / 2 + 0.15, 2.0])
                        linear_extrude(height = clamp_width_z - 4.0)
                            polygon(points = [[-1.4, -0.4], [1.4, -0.4], [0, 0.75]]);
                }
            }
        }

        // 1. Hollow cylindrical bore for rotating snap-lock barrel
        translate([barrel_cx, barrel_cy, -eps])
            cylinder(r = housing_ir, h = clamp_width_z + 2 * eps);

        // 2. Front-top 45-deg flared cable loading slit along full housing length
        //    (Allows cables to drop in when barrel is rotated OPEN, then locks at 90 deg!)
        translate([barrel_cx, barrel_cy, -eps])
            rotate([0, 0, 135])
                linear_extrude(height = clamp_width_z + 2 * eps)
                    polygon(points = [
                        [0, -safe_cable_dia / 2 - 0.4],
                        [housing_or + 3.0, -safe_cable_dia / 2 - 2.6],
                        [housing_or + 3.0,  safe_cable_dia / 2 + 2.6],
                        [0,  safe_cable_dia / 2 + 0.4]
                    ]);

        // 3. Individual rear cable-head retention notches (prevent plugs slipping through)
        start_z = (clamp_width_z - (safe_slots - 1) * slot_pitch) / 2;
        for (i = [0 : safe_slots - 1]) {
            sz = start_z + i * slot_pitch;
            // Outer chamfered relief ring on barrel housing edge
            translate([barrel_cx - housing_or * 0.7, barrel_cy + housing_or * 0.7, sz])
                rotate([0, 90, -45])
                    cylinder(d1 = safe_cable_dia + 0.8, d2 = safe_cable_dia + 2.8, h = 4.5, center = true);
        }

        // 4. Female 45-deg Support-Free Dovetail Track underneath bottom arm
        //    (Accepts Under-Desk Power Brick Cradle or daisy-chained cable trays!)
        translate([safe_reach * 0.52, -safe_desk_t / 2 - safe_arm_t - 1.25, -eps])
            linear_extrude(height = clamp_width_z + 2 * eps)
                dovetail_2d(clearance = safe_dt_clr);

        // 5. 0.6mm Debossed desk-thickness size stamp on flat side face (Z = 0)
        translate([safe_reach * 0.45, safe_desk_t / 2 + safe_arm_t / 2, -eps])
            linear_extrude(height = 0.6 + eps)
                mirror([1, 0, 0])
                    text(str("T", round(safe_desk_t)), size = 4.2,
                         halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

// ============================================================================
//  Component 2: 45-deg Rotating Snap-Lock Cable Barrel (Prints Upright Z = 0)
//  Insert into clamp housing, drop cables into slots, twist 90 deg to lock!
// ============================================================================
module rotating_lock_barrel() {
    knob_h    = 8.5;
    knob_r    = housing_or + 1.2;
    total_len = clamp_width_z + 2.0; // Slight overhang for snap retaining ring
    start_z   = knob_h + (clamp_width_z - (safe_slots - 1) * slot_pitch) / 2;

    difference() {
        union() {
            // Ergonomic 45-deg chamfered twist thumb-knob at base (prints flat on Z = 0)
            cylinder(r1 = knob_r - 0.8, r2 = knob_r, h = 0.8);
            translate([0, 0, 0.8 - eps])
                cylinder(r = knob_r, h = knob_h - 1.6 + eps);
            translate([0, 0, knob_h - 0.8 - eps])
                cylinder(r1 = knob_r, r2 = barrel_r, h = 0.8 + eps);

            // Wing pointer lever on thumb knob (shows OPEN vs LOCKED angle visually)
            hull() {
                cylinder(r = knob_r * 0.65, h = knob_h - 0.8);
                translate([knob_r + 3.2, 0, 0])
                    cylinder(r = 2.6, h = knob_h - 0.8);
            }

            // Main rotating barrel shaft
            translate([0, 0, knob_h - eps])
                cylinder(r = barrel_r, h = total_len + eps);

            // Top 45-deg self-supporting split snap-retention lip (clicks through housing!)
            translate([0, 0, knob_h + clamp_width_z - 0.2])
                cylinder(r1 = barrel_r, r2 = barrel_r + 0.75, h = 1.0);
            translate([0, 0, knob_h + clamp_width_z + 0.78])
                cylinder(r1 = barrel_r + 0.75, r2 = barrel_r - 0.6, h = 1.4);
        }

        // Cable-capture pockets along barrel length (45-deg chamfered roofs = 0 supports!)
        for (i = [0 : safe_slots - 1]) {
            sz = start_z + i * slot_pitch;
            // Horizontal cable cradle slot passing to one side of barrel
            translate([0, 0, sz]) {
                // 45-deg teardrop cross-section slot so zero overhangs during upright print
                hull() {
                    translate([0, 0, 0])
                        rotate([0, 90, 0])
                            cylinder(d = safe_cable_dia + 0.6, h = barrel_od + 4.0);
                    translate([0, 0, safe_cable_dia * 0.45])
                        rotate([0, 90, 0])
                            cylinder(d = 1.2, h = barrel_od + 4.0);
                }
            }
        }

        // Split flex kerf at top snap-lip so barrel clicks smoothly into clamp housing
        translate([-barrel_r - 1.0, -0.7, knob_h + clamp_width_z - 6.0])
            cube([barrel_od + 2.0, 1.4, 9.5]);
    }
}

// ============================================================================
//  Component 3: Under-Desk Ventilated Power Brick Modular Cradle
//  (Prints Upright on End Z = 0, Zero Supports; Slides onto Clamp Dovetail
//   OR mounts standalone under desk via VHB tape / M4 countersunk screws)
// ============================================================================
module power_brick_cradle() {
    wall_t    = 3.0;
    in_w      = safe_brick_w + 1.6;
    in_h      = safe_brick_h + 1.6;
    out_w     = in_w + 2 * wall_t;
    out_h     = in_h + 2 * wall_t;
    cradle_z  = safe_brick_l; // Prints vertically along Z for 100% support-free bridge!

    difference() {
        union() {
            // Main hollow rectangular cradle sleeve with 45-deg outer corner chamfers
            linear_extrude(height = cradle_z, convexity = 6)
                offset(delta = 2.0, chamfer = true)
                    square([out_w - 4.0, out_h - 4.0], center = true);

            // Top Male 45-deg Support-Free Dovetail Rail (mates with Desk Clamp!)
            // Runs vertically along Z = 0..cradle_z -> 100% 0 supports!
            translate([0, out_h / 2 - 0.1, 0])
                linear_extrude(height = cradle_z, convexity = 4)
                    dovetail_2d(clearance = 0);
        }

        // Hollow power-brick bay
        translate([0, 0, -eps])
            linear_extrude(height = cradle_z + 2 * eps)
                offset(r = 1.5)
                    square([in_w - 3.0, in_h - 3.0], center = true);

        // Front & rear 45-deg entry chamfers
        translate([0, 0, -eps])
            hull() {
                linear_extrude(height = 0.05)
                    square([in_w + 1.4, in_h + 1.4], center = true);
                translate([0, 0, 0.8])
                    linear_extrude(height = 0.05)
                        square([in_w, in_h], center = true);
            }

        // Open top inspection / heat-dissipation relief slot on bottom face (-Y)
        translate([0, -out_h / 2, cradle_z / 2])
            cube([in_w * 0.55, wall_t + 3.0, cradle_z - 16.0], center = true);

        // 45-deg Diamond Convection Cooling Vents on both left & right side walls
        if (enable_cooling_vents) {
            vent_size = min(11.0, max(6.5, in_h * 0.34));
            vent_step = vent_size * 1.65;
            vent_n    = max(2, floor((cradle_z - 24.0) / vent_step));
            z0        = (cradle_z - (vent_n - 1) * vent_step) / 2;

            for (i = [0 : vent_n - 1]) {
                translate([0, 0, z0 + i * vent_step])
                    rotate([0, 90, 0])
                        linear_extrude(height = out_w + 4.0, center = true)
                            diamond_vent_2d(size = vent_size);
            }
        }

        // Two optional M4 screw mounting keyholes inside top dovetail spine (standalone option)
        for (sz = [18.0, cradle_z - 18.0]) {
            translate([0, out_h / 2 + 1.0, sz])
                rotate([90, 0, 0])
                    cylinder(d = 4.4, h = wall_t + dt_depth + 4.0, center = true);
        }
    }

    // Subtle 45-deg bottom anti-slide retention tabs at Z = 0 end so brick won't push through
    for (sx = [-1, 1]) {
        translate([sx * (in_w / 2 - 2.0), 0, 0])
            linear_extrude(height = 2.4)
                square([4.2, in_h * 0.55], center = true);
    }
}

// ============================================================================
//  Master Render Router (A1 mini 180x180mm Build-Plate Compatible)
// ============================================================================
if (render_mode == "desk_clamp_body") {
    desk_clamp_body();
} else if (render_mode == "rotating_lock_barrel") {
    rotating_lock_barrel();
} else if (render_mode == "power_brick_cradle") {
    power_brick_cradle();
} else if (render_mode == "assembled_preview") {
    color("DimGray")
        desk_clamp_body();
    color("DarkOrange")
        translate([-housing_or + 1.5, safe_desk_t / 2 + safe_arm_t * 0.15, -8.5])
            rotate([0, 0, 45])
                rotating_lock_barrel();
    color("SlateGray")
        translate([safe_reach * 0.52, -safe_desk_t / 2 - safe_arm_t - 1.25 - (safe_brick_h + 7.6) / 2, -20.0])
            power_brick_cradle();
} else {
    // "all_parts_plate": Clamp (flat on side) + Barrel + Cradle packed inside <= 165x165mm
    translate([-45.0, 22.0, 0])
        desk_clamp_body();

    translate([-62.0, -38.0, 0])
        rotating_lock_barrel();

    translate([42.0, -18.0, 0])
        power_brick_cradle();
}
