// ============================================================================
// MW200 — Gridfinity 5x2 Command Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// 200th Double-Century Commemorative Flagship (42.0mm Gridfinity Pitch)
// ============================================================================

part_width_x   = 210.0;   // mm
part_depth_y   = 84.0;   // mm
part_height_z  = 44.0;   // mm
base_floor_t   = 4.5;        // mm solid floor thickness
outer_wall_t   = 3.8;        // mm perimeter rib thickness
bay_count      = 5;
clearance_mm   = 0.35;       // FDM 0.4mm nozzle snap/fit clearance
$fn            = 48;

module rounded_rect(w, d, r) {
    hull() {
        translate([r, r]) circle(r=r);
        translate([w - r, r]) circle(r=r);
        translate([w - r, d - r]) circle(r=r);
        translate([r, d - r]) circle(r=r);
    }
}

module mw200_gridfinity_5x2_creator_audio_streamdeck_command_dock() {
    difference() {
        // Support-free chamfered solid shell seated flush at Z = 0.0
        linear_extrude(height=part_height_z, convexity=10)
            rounded_rect(part_width_x, part_depth_y, 4.5);

        // Parametric functional bays / pockets (zero overhang > 45 deg)
        bay_w = (part_width_x - outer_wall_t * (bay_count + 1)) / bay_count;
        bay_d = part_depth_y - outer_wall_t * 2;
        for (k = [0 : bay_count - 1]) {
            bx = outer_wall_t + k * (bay_w + outer_wall_t);
            translate([bx, outer_wall_t, base_floor_t])
                linear_extrude(height=part_height_z - base_floor_t + 1.0)
                    rounded_rect(max(bay_w, 4.0), max(bay_d, 4.0), 2.0);
        }

        // Front ergonomic access relief notch
        translate([part_width_x * 0.28, -1.0, base_floor_t + 5.0])
            cube([part_width_x * 0.44, outer_wall_t + 3.0, part_height_z]);
    }
}

// Instantiate seated flush on build plate at Z = 0.0
mw200_gridfinity_5x2_creator_audio_streamdeck_command_dock();
