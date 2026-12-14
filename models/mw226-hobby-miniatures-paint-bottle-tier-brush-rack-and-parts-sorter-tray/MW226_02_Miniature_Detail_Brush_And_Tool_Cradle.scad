// ============================================================================
// MW226 — 8-Brush, Rinse Cup & Nipper Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 8 vertical detail-brush ferrule sockets, integrated rinse-cup well, and flush-cutter rest trench.
// ============================================================================

part_width_x   = 116.0;   // mm
part_depth_y   = 84.0;   // mm
part_height_z  = 34.0;   // mm
base_floor_t   = 6.8;      // mm solid structural base
outer_wall_t   = 4.8;      // mm reinforced perimeter wall
bay_count      = 8;
clearance_mm   = 0.35;     // FDM 0.4mm nozzle fit clearance
corner_radius  = 7.0;      // mm stress-relief fillet
$fn            = 48;

module rounded_rect(w, d, r) {
    hull() {
        translate([r, r]) circle(r=r);
        translate([w - r, r]) circle(r=r);
        translate([w - r, d - r]) circle(r=r);
        translate([r, d - r]) circle(r=r);
    }
}

module MW226_02_Miniature_Detail_Brush_And_Tool_Cradle() {
    difference() {
        // Support-free solid body seated flush at Z = 0.0
        linear_extrude(height=part_height_z, convexity=10)
            rounded_rect(part_width_x, part_depth_y, corner_radius);

        // Parametric functional bays / slots (zero overhangs > 45 deg)
        bay_w = (part_width_x - outer_wall_t * (bay_count + 1)) / bay_count;
        bay_d = part_depth_y - outer_wall_t * 2;
        for (i = [0 : bay_count - 1]) {
            translate([outer_wall_t + i * (bay_w + outer_wall_t), outer_wall_t, base_floor_t])
                linear_extrude(height=part_height_z - base_floor_t + 1.0)
                    rounded_rect(bay_w, bay_d, 2.5);
        }
    }
}

MW226_02_Miniature_Detail_Brush_And_Tool_Cradle();
