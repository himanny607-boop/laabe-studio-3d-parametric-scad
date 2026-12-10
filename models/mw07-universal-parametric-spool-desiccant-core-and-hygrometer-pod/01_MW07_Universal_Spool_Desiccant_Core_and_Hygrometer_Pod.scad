/*
 * ============================================================================
 *  Laabe Studio — Universal Parametric Spool Desiccant Core & Hygrometer Pod
 * ============================================================================
 *  Model ID      : MW07-01 (LS-SKU-064)
 *  Series        : MW07_Universal_Parametric_Spool_Desiccant_Core_and_Hygrometer_Pod
 *  Author        : Laabe Studio
 *  Website       : https://laabe-studio.pages.dev/
 *  Compatibility : Bambu Lab (55mm), Sunlu (63mm), eSUN / Cardboard Spools (48-76mm)
 *  Printability  : 100% Support-Free FDM (Z = 0 flat, all overhangs <= 45 deg,
 *                  A1 mini 180x180mm single-plate compatible)
 *  Engineering   : 1.6mm Zero-Spill vertical airflow slots, 45-deg self-supporting
 *                  tri-lug twist-lock cap, optional Round/Rect hygrometer pod,
 *                  integrated support-free silica bead pouring funnel.
 * ============================================================================
 */

/* [Render & Build Plate Layout] */
// Select which component(s) to generate (all_parts_plate fits A1 mini 180x180mm)
render_mode = "all_parts_plate"; // [all_parts_plate, core_body, twist_lock_cap, fill_funnel, assembled_preview]

/* [Spool Fit Dimensions (mm)] */
// Spool center hole inner diameter (Bambu=55.0, Sunlu=63.0, Cardboard=72.0)
spool_inner_dia = 55.0; // [48.0:0.5:76.0]
// Spool inner width / cylinder length (Bambu reusable=60.0)
spool_width = 60.0; // [42.0:1.0:75.0]
// Radial fit clearance inside spool center hole (mm)
spool_fit_clearance = 0.6; // [0.2:0.1:1.6]
// Outer flange overhang lip to prevent core sliding through spool (mm)
flange_overhang = 4.2; // [2.5:0.2:8.0]
// Add anti-wobble alignment ribs (locks two-piece & cardboard spools)
enable_alignment_ribs = true;

/* [Hygrometer Pod Options] */
// Built-in hygrometer mount on the twist-lock cap
hygrometer_slot = "Round_41.5mm"; // [None, Round_41.5mm, Rect_45x26mm]
// Extra snap-fit clearance for hygrometer cutout (mm)
hygrometer_clearance = 0.35; // [0.10:0.05:0.80]

/* [Zero-Spill Silica Vent & Twist-Lock Tolerances] */
// Vertical airflow slot width (hard-clamped <= 1.6mm to block 2-4mm silica beads)
vent_slot_width = 1.6; // [1.2:0.1:1.6]
// Twist-lock radial & axial clearance (0.35mm recommended; test with MW07-02)
thread_clearance = 0.35; // [0.20:0.05:0.55]
// Structural cylinder wall thickness (mm)
wall_thickness = 2.0; // [1.8:0.2:3.2]

/* [Funnel & Mesh Quality] */
// Top pouring mouth diameter of the included silica fill funnel (mm)
funnel_mouth_dia = 78.0; // [60.0:2.0:96.0]
// Curve resolution ($fn <= 64 keeps MakerWorld Parametric Model Maker fast)
$fn = 48;

// ============================================================================
//  Defensive Parameter Clamping & Derived Engineering Constants
// ============================================================================
eps = 0.02;

safe_spool_dia   = min(76.0, max(48.0, spool_inner_dia));
safe_spool_w     = min(75.0, max(42.0, spool_width));
safe_fit_clr     = min(1.6,  max(0.2,  spool_fit_clearance));
safe_flange_over = min(8.0,  max(2.5,  flange_overhang));
safe_wall        = min(3.2,  max(1.8,  wall_thickness));
safe_vent_w      = min(1.6,  max(1.2,  vent_slot_width)); // Hard <= 1.6mm zero-spill lock
safe_lock_clr    = min(0.55, max(0.20, thread_clearance));
safe_hygro_clr   = min(0.80, max(0.10, hygrometer_clearance));

body_od          = max(45.0, safe_spool_dia - safe_fit_clr);
body_r           = body_od / 2;
inner_r          = body_r - safe_wall;

// Base flange dimensions (prints flat on Z = 0)
flange_h         = 3.4;
flange_r         = body_r + safe_flange_over;

// Twist-lock neck geometry (45-deg self-supporting tri-lug bayonet)
lug_depth        = 1.45;
lug_flat_h       = 1.6;
lug_total_h      = 2 * lug_depth + lug_flat_h; // 4.5mm, top & bottom strictly 45 deg
neck_h           = 9.6;
neck_base_z      = safe_spool_w - neck_h;
neck_outer_r     = body_r - 1.8;               // Stepped neck so cap OD matches spool safely
neck_inner_r     = neck_outer_r - safe_wall;
lug_z_start      = neck_base_z + 2.4;

// Cap outer radius auto-expands defensively if Rect/Round hygrometer requires more clearance
hygro_round_d    = 41.5 + safe_hygro_clr;
hygro_rect_w     = 45.2 + safe_hygro_clr;
hygro_rect_h     = 26.2 + safe_hygro_clr;
min_cap_r_hygro  = (hygrometer_slot == "Rect_45x26mm")
                   ? (sqrt(pow(hygro_rect_w / 2, 2) + pow(hygro_rect_h / 2, 2)) + 2.4)
                   : (hygrometer_slot == "Round_41.5mm")
                     ? (hygro_round_d / 2 + 2.6)
                     : (neck_outer_r + lug_depth + safe_wall + 1.2);

cap_socket_r     = neck_outer_r + safe_lock_clr;
cap_outer_r      = max(body_r + safe_flange_over * 0.75, min_cap_r_hygro, cap_socket_r + lug_depth + safe_wall + 1.0);
cap_top_plate_h  = (hygrometer_slot == "None") ? 2.6 : 11.0; // Deep bezel for hygrometer body
cap_total_h      = cap_top_plate_h + neck_h + 0.6;

// Funnel dimensions
safe_funnel_top_r = max(neck_inner_r + 10.0, min(48.0, funnel_mouth_dia / 2));

// ============================================================================
//  Helper Primitives (Strictly 0-Support / <= 45 deg Overhangs)
// ============================================================================

// Single 45-deg self-supporting bayonet lug swept around Z
module bayonet_lug_arc(r_base, depth, flat_h, arc_deg) {
    rotate_extrude(angle = arc_deg, convexity = 4)
        polygon(points = [
            [r_base - 0.3, 0],
            [r_base + depth, depth],
            [r_base + depth, depth + flat_h],
            [r_base - 0.3, 2 * depth + flat_h]
        ]);
}

// 45-deg chamfered vertical vent slot cutout (pointed 45-deg arch at top & bottom)
module vertical_vent_slot(slot_w, slot_h, radial_depth) {
    half_w = slot_w / 2;
    arch_h = half_w; // 45-deg pointed arch
    straight_h = max(2.0, slot_h - 2 * arch_h);
    rotate([90, 0, 90])
    linear_extrude(height = radial_depth, center = true)
        polygon(points = [
            [0, 0],
            [half_w, arch_h],
            [half_w, arch_h + straight_h],
            [0, straight_h + 2 * arch_h],
            [-half_w, arch_h + straight_h],
            [-half_w, arch_h]
        ]);
}

// Radial zero-spill base/cap ventilation grid (all gaps strictly <= safe_vent_w)
module radial_vent_cutouts(max_r, plate_h, inner_keep_r = 4.5) {
    ring_count = max(1, floor((max_r - inner_keep_r - 2.0) / 4.2));
    for (ri = [0 : ring_count - 1]) {
        rr = inner_keep_r + 1.8 + ri * 4.2;
        if (rr + safe_vent_w / 2 < max_r - 1.6) {
            circum = 2 * PI * rr;
            seg_n = max(4, floor(circum / 9.5));
            seg_ang = 360 / seg_n;
            rib_ang = (2.2 / rr) * (180 / PI);
            cut_ang = max(8, seg_ang - rib_ang);
            for (k = [0 : seg_n - 1]) {
                rotate([0, 0, k * seg_ang + ri * 15])
                    translate([0, 0, -eps])
                        rotate_extrude(angle = cut_ang, convexity = 4)
                            translate([rr - safe_vent_w / 2, 0])
                                square([safe_vent_w, plate_h + 2 * eps]);
            }
        }
    }
}

// ============================================================================
//  Component 1: Desiccant Core Body (Prints Upright on Z = 0, Zero Supports)
// ============================================================================
module desiccant_core_body() {
    vent_z_start = flange_h + 4.2;
    vent_z_end   = neck_base_z - 4.0;
    vent_h       = max(8.0, vent_z_end - vent_z_start);
    vent_count   = max(16, floor((2 * PI * body_r) / (safe_vent_w + 2.2)));

    difference() {
        union() {
            // 1. Bottom flange with 0.8mm 45-deg anti-elephant-foot bottom bevel
            cylinder(r1 = flange_r - 0.8, r2 = flange_r, h = 0.8);
            translate([0, 0, 0.8 - eps])
                cylinder(r = flange_r, h = flange_h - 1.6 + eps);
            translate([0, 0, flange_h - 0.8 - eps])
                cylinder(r1 = flange_r, r2 = body_r, h = max(0.8, safe_flange_over * 0.65));

            // 2. Main cylindrical silica chamber
            translate([0, 0, flange_h - eps])
                cylinder(r = body_r, h = neck_base_z - flange_h + eps);

            // 3. 45-deg stepped shoulder into twist-lock neck
            translate([0, 0, neck_base_z - 1.8])
                cylinder(r1 = body_r, r2 = neck_outer_r, h = 1.8 + eps);

            // 4. Twist-lock neck cylinder with top 45-deg lead-in chamfer
            translate([0, 0, neck_base_z - eps])
                cylinder(r = neck_outer_r, h = neck_h - 0.8 + eps);
            translate([0, 0, safe_spool_w - 0.8 - eps])
                cylinder(r1 = neck_outer_r, r2 = neck_outer_r - 0.8, h = 0.8 + eps);

            // 5. Three 120-deg symmetric 45-deg self-supporting bayonet lock lugs
            for (i = [0 : 2]) {
                rotate([0, 0, i * 120])
                    translate([0, 0, lug_z_start])
                        bayonet_lug_arc(neck_outer_r, lug_depth, lug_flat_h, 34);
            }

            // 6. Optional anti-wobble alignment ribs for Bambu / Sunlu / Cardboard spools
            if (enable_alignment_ribs) {
                rib_h = max(10.0, neck_base_z - flange_h - 10.0);
                for (i = [0 : 5]) {
                    rotate([0, 0, i * 60 + 30])
                        translate([body_r - 0.3, 0, flange_h + 5.0])
                            hull() {
                                translate([0, 0, 0])
                                    cube([0.4, 2.2, 0.2], center = true);
                                translate([0.45, 0, 1.5])
                                    cube([0.6, 1.8, rib_h - 3.0], center = false);
                                translate([0, 0, rib_h])
                                    cube([0.4, 2.2, 0.2], center = true);
                            }
                }
            }
        }

        // Hollow internal desiccant chamber (45-deg tapered transition to neck ID)
        translate([0, 0, 2.4])
            cylinder(r = inner_r, h = neck_base_z - 2.4 - 2.2);
        translate([0, 0, neck_base_z - 2.2 - eps])
            cylinder(r1 = inner_r, r2 = neck_inner_r, h = 2.2 + 2 * eps);
        translate([0, 0, neck_base_z])
            cylinder(r = neck_inner_r, h = neck_h + 2.0);

        // Zero-spill 1.6mm vertical airflow slots around main chamber
        for (i = [0 : vent_count - 1]) {
            rotate([0, 0, i * (360 / vent_count)])
                translate([body_r - safe_wall / 2, 0, vent_z_start])
                    vertical_vent_slot(safe_vent_w, vent_h, safe_wall + 4.0);
        }

        // Zero-spill radial airflow grid on bottom base plate
        radial_vent_cutouts(inner_r - 0.6, 2.6, 5.0);

        // Minimal 0.6mm debossed size stamp on underside center hub (zero stringing)
        translate([0, 0, -eps])
            linear_extrude(height = 0.6 + eps)
                mirror([1, 0, 0])
                    text(str("D", round(safe_spool_dia)), size = 3.8,
                         halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

// ============================================================================
//  Component 2: 45-deg Self-Supporting Twist-Lock Cap + Optional Hygrometer Pod
//  (Prints Upside-Down on Z = 0, Zero Supports)
// ============================================================================
module twist_lock_cap() {
    knurl_n        = 24;
    lug_slot_h     = lug_total_h + 2 * safe_lock_clr;
    lug_slot_r     = cap_socket_r + lug_depth + safe_lock_clr;
    entry_arc_deg  = 40;
    lock_arc_deg   = 82;
    slot_z_local   = cap_total_h - (safe_spool_w - lug_z_start) - safe_lock_clr;

    difference() {
        union() {
            // Outer cylindrical cap body with 0.8mm 45-deg bottom chamfer (on Z = 0)
            cylinder(r1 = cap_outer_r - 0.8, r2 = cap_outer_r, h = 0.8);
            translate([0, 0, 0.8 - eps])
                cylinder(r = cap_outer_r, h = cap_total_h - 1.6 + eps);
            translate([0, 0, cap_total_h - 0.8 - eps])
                cylinder(r1 = cap_outer_r, r2 = cap_outer_r - 0.8, h = 0.8 + eps);

            // 24 ergonomic knurling grip flutes (with 45-deg top/bottom lead-ins)
            for (k = [0 : knurl_n - 1]) {
                rotate([0, 0, k * (360 / knurl_n)])
                    translate([cap_outer_r - 0.2, 0, 1.2])
                        hull() {
                            cylinder(r = 0.25, h = 0.2, $fn = 12);
                            translate([0.55, 0, 1.0])
                                cylinder(r = 0.75, h = cap_total_h - 4.4, $fn = 12);
                            translate([0, 0, cap_total_h - 2.6])
                                cylinder(r = 0.25, h = 0.2, $fn = 12);
                        }
            }
        }

        // Main internal bore to receive core neck
        translate([0, 0, cap_top_plate_h - eps])
            cylinder(r = cap_socket_r, h = neck_h + 2.0);

        // 45-deg lead-in flare at open mouth of cap
        translate([0, 0, cap_total_h - 1.2])
            cylinder(r1 = cap_socket_r, r2 = cap_socket_r + 1.2, h = 1.2 + eps);

        // Three 120-deg bayonet entry channels + 45-deg self-supporting rotational lock grooves
        for (i = [0 : 2]) {
            rotate([0, 0, i * 120]) {
                // Vertical entry chute from open mouth down to lock groove
                translate([0, 0, slot_z_local + lug_depth])
                    rotate_extrude(angle = entry_arc_deg, convexity = 4)
                        translate([cap_socket_r - 0.5, 0])
                            square([lug_depth + safe_lock_clr + 0.6, cap_total_h - slot_z_local + 1.0]);

                // 45-deg beveled rotational twist-lock groove
                translate([0, 0, slot_z_local])
                    bayonet_lug_arc(cap_socket_r - 0.2, lug_depth + safe_lock_clr + 0.25,
                                    lug_flat_h + 1.5 * safe_lock_clr, lock_arc_deg);
            }
        }

        // Hygrometer Mounting Option or Zero-Spill Vented Top
        if (hygrometer_slot == "Round_41.5mm") {
            // Front bezel rim retains hygrometer face; inner sensor stays open to desiccant chamber
            translate([0, 0, -eps])
                cylinder(d = hygro_round_d, h = cap_top_plate_h + 2 * eps);
            // 0.6mm 45-deg front face chamfer
            translate([0, 0, -eps])
                cylinder(d1 = hygro_round_d + 1.2, d2 = hygro_round_d, h = 0.6 + eps);
            // Side spring-clip relief notches for standard mini round hygrometers
            for (ang = [0, 180]) {
                rotate([0, 0, ang])
                    translate([hygro_round_d / 2 - 0.6, 0, 2.2])
                        cube([2.4, 5.2, cap_top_plate_h], center = true);
            }
        } else if (hygrometer_slot == "Rect_45x26mm") {
            // Rectangular FY-10 / generic mini hygrometer cutout
            translate([0, 0, (cap_top_plate_h + 2 * eps) / 2 - eps])
                cube([hygro_rect_w, hygro_rect_h, cap_top_plate_h + 2 * eps], center = true);
            // 45-deg entry lead-in chamfer on front face (Z = 0)
            hull() {
                translate([0, 0, -eps])
                    linear_extrude(height = 0.05)
                        square([hygro_rect_w + 1.2, hygro_rect_h + 1.2], center = true);
                translate([0, 0, 0.6])
                    linear_extrude(height = 0.05)
                        square([hygro_rect_w, hygro_rect_h], center = true);
            }
            // Side clip relief recesses
            for (sx = [-1, 1]) {
                translate([sx * (hygro_rect_w / 2), 0, cap_top_plate_h / 2 + 1.5])
                    cube([2.0, 9.0, cap_top_plate_h], center = true);
            }
        } else {
            // Pure high-airflow zero-spill desiccant cap
            radial_vent_cutouts(cap_socket_r - 2.0, cap_top_plate_h + 0.5, 4.5);
        }
    }

    // Add 3 micro-detent bumps inside lock groove ends for crisp snap feedback
    for (i = [0 : 2]) {
        rotate([0, 0, i * 120 + lock_arc_deg - 4])
            translate([cap_socket_r + lug_depth * 0.55, 0, slot_z_local + lug_slot_h / 2])
                scale([0.7, 1.0, 1.2])
                    sphere(r = 0.45, $fn = 16);
    }
}

// ============================================================================
//  Component 3: Support-Free 45-deg Silica Pouring Funnel (Prints Upright Z = 0)
// ============================================================================
module fill_funnel() {
    spout_or      = neck_inner_r - 0.35;
    spout_ir      = max(10.0, spout_or - 1.6);
    spout_h       = 8.5;
    cone_dr       = safe_funnel_top_r - spout_or;
    cone_h        = max(18.0, cone_dr); // Strict 45-deg cone wall (100% support-free)
    rim_h         = 3.2;
    total_h       = spout_h + cone_h + rim_h;

    difference() {
        union() {
            // Spout sleeve that drops cleanly inside desiccant core neck
            cylinder(r1 = spout_or - 0.5, r2 = spout_or, h = 0.6);
            translate([0, 0, 0.6 - eps])
                cylinder(r = spout_or, h = spout_h - 0.6 + eps);

            // Collar stop ring (45-deg transition)
            translate([0, 0, spout_h - 2.2])
                cylinder(r1 = spout_or, r2 = spout_or + 2.2, h = 2.2 + eps);

            // 45-deg wide-mouth pouring cone
            translate([0, 0, spout_h - eps])
                cylinder(r1 = spout_or + 2.2, r2 = safe_funnel_top_r, h = cone_h + eps);

            // Top reinforced pouring lip
            translate([0, 0, spout_h + cone_h - eps])
                cylinder(r = safe_funnel_top_r, h = rim_h + eps);
        }

        // Smooth internal pouring bore (no bead-catching steps)
        translate([0, 0, -eps])
            cylinder(r = spout_ir, h = spout_h + 2 * eps);
        translate([0, 0, spout_h - eps])
            cylinder(r1 = spout_ir, r2 = safe_funnel_top_r - 1.8, h = cone_h + 2 * eps);
        translate([0, 0, spout_h + cone_h - eps])
            cylinder(r = safe_funnel_top_r - 1.8, h = rim_h + 1.0);
    }
}

// ============================================================================
//  Master Render Router (A1 mini 180x180mm Build-Plate Safe)
// ============================================================================
if (render_mode == "core_body") {
    desiccant_core_body();
} else if (render_mode == "twist_lock_cap") {
    twist_lock_cap();
} else if (render_mode == "fill_funnel") {
    fill_funnel();
} else if (render_mode == "assembled_preview") {
    color("DimGray")
        desiccant_core_body();
    color("DarkOrange")
        translate([0, 0, safe_spool_w + cap_top_plate_h + 0.4])
            rotate([180, 0, 45])
                twist_lock_cap();
} else {
    // "all_parts_plate": Compact triangular plate layout <= 165x165mm (A1 mini Ready)
    sep_x = max(flange_r + cap_outer_r + 8.0, 74.0);
    sep_y = max(max(flange_r, cap_outer_r) + safe_funnel_top_r + 6.0, 74.0);

    translate([-sep_x / 2, -sep_y * 0.35, 0])
        desiccant_core_body();

    translate([sep_x / 2, -sep_y * 0.35, 0])
        twist_lock_cap();

    translate([0, sep_y * 0.58, 0])
        fill_funnel();
}
