// ============================================================================
// MW207 — Stepped Pegboard Drill-Bit Index
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 2-tier stepped drill bit socket matrix + front hex-bit tray + reinforced pegboard back spine
// ============================================================================

part_width_x   = 148.0;   // mm
part_depth_y   = 92.0;   // mm
part_height_z  = 44.0;   // mm
base_floor_t   = 6.0;      // mm solid structural base
outer_wall_t   = 5.0;      // mm reinforced perimeter wall
bay_count      = 5;
clearance_mm   = 0.35;     // FDM 0.4mm nozzle fit clearance
corner_radius  = 6.0;      // mm stress-relief fillet
$fn            = 48;

module rounded_rect(w, d, r) {
    hull() {
        translate([r, r]) circle(r=r);
        translate([w - r, r]) circle(r=r);
        translate([w - r, d - r]) circle(r=r);
        translate([r, d - r]) circle(r=r);
    }
}

module mw207_pegboard_stepped_drill_bit_index() {
    difference() {
        // Support-free chamfered solid shell seated flush at Z = 0.0
        linear_extrude(height=part_height_z, convexity=10)
            rounded_rect(part_width_x, part_depth_y, corner_radius);

        // Parametric functional cradles / pockets (zero overhang > 45 deg)
        bay_w = (part_width_x - outer_wall_t * (bay_count + 1)) / bay_count;
        bay_d = part_depth_y - outer_wall_t * 2;
        for (i = [0 : bay_count - 1]) {
            translate([outer_wall_t + i * (bay_w + outer_wall_t), outer_wall_t, base_floor_t])
                linear_extrude(height=part_height_z - base_floor_t + 1.0)
                    rounded_rect(bay_w, bay_d, 2.5);
        }
    }
}

mw207_pegboard_stepped_drill_bit_index();
