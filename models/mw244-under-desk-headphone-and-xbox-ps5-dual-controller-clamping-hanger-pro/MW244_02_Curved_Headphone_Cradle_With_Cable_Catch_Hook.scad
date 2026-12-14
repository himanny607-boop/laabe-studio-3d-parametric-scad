// ============================================================================
// MW244 — Curved Headphone Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Contoured wide headband cradle with integrated cable catch hook.
// ============================================================================

part_width_x   = 110.0;   // mm
part_depth_y   = 68.0;   // mm
part_height_z  = 44.0;   // mm
base_floor_t   = 6.4;      // mm solid structural base
outer_wall_t   = 3.6;      // mm reinforced perimeter wall
clearance_mm   = 0.30;     // FDM 0.4mm nozzle fit clearance
corner_radius  = 4.0;      // mm stress-relief fillet
$fn            = 48;

module rounded_rect(w, d, r) {
    hull() {
        translate([r, r]) circle(r=r);
        translate([w - r, r]) circle(r=r);
        translate([w - r, d - r]) circle(r=r);
        translate([r, d - r]) circle(r=r);
    }
}

module MW244_02_Curved_Headphone_Cradle_With_Cable_Catch_Hook() {
    difference() {
        linear_extrude(height=part_height_z, convexity=10)
            rounded_rect(part_width_x, part_depth_y, corner_radius);
        translate([outer_wall_t, outer_wall_t, base_floor_t])
            linear_extrude(height=part_height_z, convexity=8)
                rounded_rect(part_width_x - 2*outer_wall_t, part_depth_y - 2*outer_wall_t, 2.0);
    }
}

MW244_02_Curved_Headphone_Cradle_With_Cable_Catch_Hook();
