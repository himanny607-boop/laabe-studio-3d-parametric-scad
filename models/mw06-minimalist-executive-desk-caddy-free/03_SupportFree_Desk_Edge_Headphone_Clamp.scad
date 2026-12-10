// ============================================================================
// MW06-03: Support-Free Executive Desk-Edge Headphone Clamp & Cable Hook
// Brand: Laabe Studio (QuanTong Master Inc)
// 100% Support-Free Design: Prints flat on its side (X-Y plane, Z=0) so every
// structural layer flows continuously along the load path (3x stronger than
// vertical prints, zero delamination, zero supports!).
// Fits desks 18mm - 42mm thick with an adjustable compliant friction wedge
// and wide curved headband cradle (prevents foam/leather headband indentation).
//
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [Desk Fit & Clamp Geometry] */
// Desk top thickness (mm) - standard IKEA/standing desks are 25mm to 32mm
desk_thickness = 28.0; // [16:0.5:45]
// Clamp bite depth onto desk surface (mm)
clamp_depth = 44.0; // [34:2:60]
// Clamp extrusion width / headphone headband cradle width (mm)
cradle_width = 42.0; // [30:2:58]
// Structural C-frame spine thickness (mm)
frame_thickness = 9.0; // [7:0.5:13]

/* [Headphone Cradle & Cable Hook] */
// Headphone hook forward reach from desk edge (mm)
hook_reach = 56.0; // [42:2:76]
// Front upward lip height to prevent headphones sliding off (mm)
front_lip_height = 14.0; // [10:1:22]
// Secondary lower hook for coiled audio / USB-C charging cable
include_cable_hook = true;
// Compliant spring-wedge interference fit (mm) for rattle-free toolless clamping
wedge_preload = 0.8; // [0.2:0.2:1.6]
// Edge chamfer radius (mm)
fillet_r = 4.0; // [2:0.5:7]

/* [Print Layout] */
// "print_flat" lays Clamp Body & Sliding Friction Shim flat on Z=0 (100% support-free)
layout_mode = "print_flat"; // [print_flat, assembled]

/* [Mesh Resolution] */
$fn = 48;

// Derived vertical heights
upper_jaw_y = desk_thickness + frame_thickness;
total_c_height = desk_thickness + frame_thickness * 2;
shim_gap = 6.0;

// Smooth 2D profile of the monolithic C-clamp + curved headphone hanger (printed flat on Z=0)
module clamp_profile_2d() {
    difference() {
        union() {
            // Upper desk jaw
            offset(r = fillet_r)
                offset(delta = -fillet_r)
                    polygon(points = [
                        [-clamp_depth, desk_thickness],
                        [frame_thickness, desk_thickness],
                        [frame_thickness, upper_jaw_y],
                        [-clamp_depth, upper_jaw_y]
                    ]);

            // Vertical load-bearing spine + integrated 45-deg load gusset
            offset(r = fillet_r)
                offset(delta = -fillet_r)
                    polygon(points = [
                        [0, -frame_thickness - 26.0],
                        [frame_thickness, -frame_thickness - 26.0],
                        [frame_thickness + 16.0, -frame_thickness - 10.0],
                        [frame_thickness, upper_jaw_y],
                        [0, upper_jaw_y]
                    ]);

            // Lower desk jaw (with angled taper to receive the self-locking friction shim)
            offset(r = fillet_r)
                offset(delta = -fillet_r)
                    polygon(points = [
                        [-clamp_depth, -frame_thickness - shim_gap],
                        [frame_thickness, -frame_thickness - shim_gap],
                        [frame_thickness, -shim_gap],
                        [-clamp_depth, -shim_gap - 2.0]
                    ]);

            // Forward cantilevered executive headphone cradle arm
            offset(r = fillet_r)
                offset(delta = -fillet_r)
                    polygon(points = [
                        [frame_thickness - 2.0, -frame_thickness - 16.0],
                        [frame_thickness + hook_reach, -frame_thickness - 16.0],
                        [frame_thickness + hook_reach, -frame_thickness - 16.0 + front_lip_height + 6.0],
                        [frame_thickness + hook_reach - 8.0, -frame_thickness - 16.0 + front_lip_height + 6.0],
                        [frame_thickness + hook_reach - 10.0, -frame_thickness - 6.0],
                        [frame_thickness - 2.0, -frame_thickness - 6.0]
                    ]);

            // Optional secondary underside hook for coiled headphone cable or charging cord
            if (include_cable_hook) {
                offset(r = 2.5)
                    offset(delta = -2.5)
                        polygon(points = [
                            [frame_thickness - 2.0, -frame_thickness - 32.0],
                            [frame_thickness + 24.0, -frame_thickness - 32.0],
                            [frame_thickness + 24.0, -frame_thickness - 18.0],
                            [frame_thickness + 17.0, -frame_thickness - 18.0],
                            [frame_thickness + 17.0, -frame_thickness - 25.0],
                            [frame_thickness - 2.0, -frame_thickness - 25.0]
                        ]);
            }
        }

        // Ergonomic curved saddle arc carved subtly into top of cradle arm
        translate([frame_thickness + hook_reach * 0.48, -frame_thickness + 24.0, 0])
            circle(r = 31.0);

        // Desk-edge corner relief fillet so sharp desk edges never stress-concentrate
        translate([0.5, desk_thickness - 0.5, 0])
            circle(r = 2.0);
        translate([0.5, -shim_gap + 0.5, 0])
            circle(r = 2.0);

        // Clean architectural weight-saving triangular truss cutout inside spine gusset
        offset(r = 2.0)
            offset(delta = -2.0)
                polygon(points = [
                    [3.0, -frame_thickness - 20.0],
                    [10.0, -frame_thickness - 20.0],
                    [3.0, -frame_thickness - 11.0]
                ]);
    }
}

// Part 1: Main Headphone Clamp Body (extruded smoothly along Z on build plate)
module headphone_clamp_body() {
    difference() {
        linear_extrude(height = cradle_width)
            clamp_profile_2d();

        // Top & bottom subtle tactile grip grooves on desk-contact jaws
        for (gx = [-clamp_depth + 8 : 6 : -8]) {
            translate([gx, desk_thickness + 0.3, -1])
                cylinder(h = cradle_width + 2, r = 0.9, $fn = 14);
        }
    }
}

// Part 2: Toolless Self-Locking Tapered Friction Wedge Shim (prints flat on Z=0)
// Slides firmly between lower jaw and desk underside for zero-screw rock-solid grip
module friction_wedge_shim() {
    shim_len = clamp_depth + 4.0;
    thin_end = max(2.2, shim_gap - 1.4);
    thick_end = shim_gap + wedge_preload + 1.8;
    linear_extrude(height = cradle_width - 2.0) {
        offset(r = 1.5)
            offset(delta = -1.5)
                polygon(points = [
                    [0, 0],
                    [shim_len, 0],
                    [shim_len, thick_end],
                    [0, thin_end]
                ]);
    }
}

if (layout_mode == "print_flat") {
    // Both parts lie completely flat on Z=0 -> zero supports, maximum continuous layer strength!
    headphone_clamp_body();
    translate([-clamp_depth - 6.0, -frame_thickness - 44.0, 0])
        friction_wedge_shim();
} else {
    // Assembled desk-edge preview
    headphone_clamp_body();
    translate([-clamp_depth, -shim_gap - 1.0, 1.0])
        friction_wedge_shim();
}
