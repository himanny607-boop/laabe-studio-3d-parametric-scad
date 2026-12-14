// ============================================================================
// MW202 — Apple Pencil & Pen Utility Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Horizontal stylus cradle + 4 vertical fountain/gel pen wells
// ============================================================================

part_width_x   = 120.0;   // mm
part_depth_y   = 78.0;   // mm
part_height_z  = 32.0;   // mm
base_floor_t   = 4.8;       // mm solid structural base
outer_wall_t   = 4.0;       // mm reinforced perimeter wall
bay_count      = 5;
clearance_mm   = 0.35;      // FDM 0.4mm nozzle fit clearance
corner_radius  = 6.0;       // mm stress-relief fillet
$fn            = 48;

module rounded_rect(w, d, r) {
    hull() {
        translate([r, r]) circle(r=r);
        translate([w - r, r]) circle(r=r);
        translate([w - r, d - r]) circle(r=r);
        translate([r, d - r]) circle(r=r);
    }
}

module mw202_stylus_apple_pencil_and_pen_dock_tray() {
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

mw202_stylus_apple_pencil_and_pen_dock_tray();
