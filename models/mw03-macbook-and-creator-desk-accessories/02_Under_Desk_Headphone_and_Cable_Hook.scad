// ============================================================================
// Laabe Studio — MW03 Model 02: Under-Desk Headphone & Dual-Cable Hook
// Dual-Mount: Tool-Free Desk Clamp (18-40mm) + Recessed Under-Desk Screw Holes
// PRINT ORIENTATION: Pre-oriented flat on its side (Z=0) -> 100% Support-Free!
// Layer lines follow the structural C-arm & hook load path for maximum strength.
// ============================================================================

/* [Desk Fit & Dual Mount] */
// Desk tabletop thickness for clamp-on mounting (mm, typical IKEA/standing desk 18-40mm)
desk_thickness = 25.0; // [18.0:1.0:40.0]
// Mounting mode: "dual" (clamp + screw holes), "clamp_only", or "screw_only"
mount_mode = "dual"; // [dual, clamp_only, screw_only]
// Clearance added to desk thickness for snug friction/pad fit (mm)
clamp_clearance = 0.6; // [0.0:0.2:2.0]

/* [Headphone Saddle Dimensions] */
// Overall extrusion width (depth of headphone headband cradle, mm)
hook_width = 40.0; // [30.0:2.0:56.0]
// Headphone cradle reach extending forward from spine (mm)
hook_reach = 56.0; // [42.0:2.0:72.0]
// Front retaining lip height so headphones never slide off (mm)
front_lip_height = 14.0; // [8.0:1.0:22.0]
// Structural spine wall thickness (mm)
beam_thickness = 9.0; // [7.0:0.5:13.0]

/* [Dual Integrated Cable Hooks] */
// Enable dual rear/lower cable management notches (USB-C / headphone audio cable)
enable_cable_hooks = true;
// Cable slot opening diameter (mm)
cable_slot_dia = 5.5; // [4.0:0.5:8.0]

/* [Screw Mount Parameters (Under-Desk)] */
// M4 wood screw shaft clearance diameter (mm)
screw_hole_dia = 4.4; // [3.4:0.2:5.5]
// Screw head countersink diameter (mm)
screw_head_dia = 8.4; // [7.0:0.2:10.5]

/* [Resolution] */
$fn = 56;

// --- Derived dimensions (2D side profile built in XY plane, extruded along Z = hook_width) ---
jaw_gap = desk_thickness + clamp_clearance;
clamp_depth = 38.0;
drop_below_desk = 48.0;
t = beam_thickness;

module profile_2d() {
    // Coordinate system in XY print plane:
    // X = horizontal depth (0 = desk front edge spine, +X = under desk, -X = outward hook)
    // Y = vertical height (0 = bottom of desk, +Y = up across desk edge, -Y = downward hook)

    // 1. Under-desk horizontal mounting flange (+X side, below desk at y in [-t, 0])
    hull() {
        translate([0, -t/2]) circle(d = t);
        translate([clamp_depth, -t/2]) circle(d = t);
    }

    // 2. Optional top clamp arm wrapping over desk edge (for "dual" and "clamp_only")
    if (mount_mode != "screw_only") {
        // Vertical clamp back spine spanning from below desk to top of desk
        hull() {
            translate([0, -t/2]) circle(d = t);
            translate([0, jaw_gap + t/2]) circle(d = t);
        }
        // Upper clamp jaw resting on top of tabletop with gentle gripping tip
        hull() {
            translate([0, jaw_gap + t/2]) circle(d = t);
            translate([clamp_depth * 0.92, jaw_gap + t/2 - 0.6]) circle(d = t * 0.88);
        }
        // Subtle 45-degree internal stiffening gusset at outer corner
        polygon(points = [
            [-t/2, -t],
            [-t/2, 6],
            [6, -t]
        ]);
    }

    // 3. Downward structural neck supporting the headphone saddle
    hull() {
        translate([0, -t/2]) circle(d = t);
        translate([0, -drop_below_desk]) circle(d = t);
    }

    // 4. Swept ergonomic curved headphone saddle (-X outward)
    // Smooth wide arc protects leather/foam headphone headbands from creasing
    hull() {
        translate([0, -drop_below_desk]) circle(d = t);
        translate([-hook_reach * 0.45, -drop_below_desk - 4]) circle(d = t * 0.95);
    }
    hull() {
        translate([-hook_reach * 0.45, -drop_below_desk - 4]) circle(d = t * 0.95);
        translate([-hook_reach, -drop_below_desk + 1]) circle(d = t * 0.9);
    }

    // 5. Front upward anti-slip retaining lip
    hull() {
        translate([-hook_reach, -drop_below_desk + 1]) circle(d = t * 0.9);
        translate([-hook_reach - 2, -drop_below_desk + front_lip_height]) circle(d = t * 0.78);
    }

    // 6. Structural diagonal reinforcement rib beneath the desk flange & neck
    polygon(points = [
        [0, -t],
        [18, -t],
        [0, -t - 18]
    ]);

    // 7. Dual integrated rear cable management hooks (+X side of downward neck)
    if (enable_cable_hooks) {
        for (idx = [0, 1]) {
            cy = -t - 18 - idx * 16;
            // Lower cable cradle arm
            hull() {
                translate([0, cy]) circle(d = 5.5);
                translate([13, cy]) circle(d = 5.0);
            }
            // Retaining nub keeping cable nested
            hull() {
                translate([13, cy]) circle(d = 5.0);
                translate([13, cy + 5.0]) circle(d = 4.2);
            }
        }
    }
}

module screw_holes_cutout() {
    // Two recessed under-desk screw holes spaced symmetrically along Z (hook_width)
    // Axis along +Y (vertical into underside of desk)
    if (mount_mode != "clamp_only") {
        z_positions = [hook_width * 0.28, hook_width * 0.72];
        for (zp = z_positions) {
            translate([clamp_depth * 0.62, -t - 1, zp])
                rotate([-90, 0, 0]) {
                    // Through-hole for screw shaft
                    cylinder(h = t + 3, d = screw_hole_dia);
                    // Countersink pocket on underside
                    cylinder(h = 3.2, d1 = screw_head_dia, d2 = screw_hole_dia);
                }
        }
    }
}

module lightening_and_grip_slots() {
    // 45-degree top/bottom edge chamfer cut on inner saddle lip is unnecessary when printing flat;
    // add two clean hex weight-relief cutouts on wide clamp flange? Keep solid for max strength!
    // Add subtle grip serrations on inner clamp faces for non-slip desk hold
    if (mount_mode != "screw_only") {
        for (gx = [10 : 6 : clamp_depth - 6]) {
            translate([gx, 0, -1])
                rotate([0, 0, 45])
                    cube([1.0, 1.0, hook_width + 2]);
        }
    }
}

module under_desk_headphone_hook() {
    // Entire part rests flat on Z=0 from Z=0 to Z=hook_width (ZERO supports!)
    difference() {
        linear_extrude(height = hook_width, convexity = 8)
            profile_2d();
        screw_holes_cutout();
        lightening_and_grip_slots();
    }
}

under_desk_headphone_hook();
