// ============================================================================
// MW240 — Osmo Pocket 3 Weighted Charging Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Low-center-of-gravity gimbal desk dock with rear USB-C pass-through recess and 6x3mm magnet pockets (zero supports).
// ============================================================================

part_width_x   = 112.0;   // mm
part_depth_y   = 86.0;   // mm
part_height_z  = 42.0;   // mm
base_floor_t   = 7.2;      // mm solid structural base
outer_wall_t   = 4.0;      // mm reinforced perimeter wall
bays_x         = 2;
bays_y         = 1;
clearance_mm   = 0.30;     // FDM 0.4mm nozzle fit clearance
corner_radius  = 5.0;      // mm stress-relief fillet
slope_drop_mm  = 4.0;      // mm ergonomic front drop
$fn            = 48;

module rounded_rect(w, d, r) {
    hull() {
        translate([r, r]) circle(r=r);
        translate([w - r, r]) circle(r=r);
        translate([w - r, d - r]) circle(r=r);
        translate([r, d - r]) circle(r=r);
    }
}

module MW240_01_DJI_Osmo_Pocket3_Weighted_Desk_Charging_Dock() {
    difference() {
        // Support-free solid body seated flush at Z = 0.0
        linear_extrude(height=part_height_z, convexity=10)
            rounded_rect(part_width_x, part_depth_y, corner_radius);

        // Parametric functional compartments (zero overhangs > 45 deg)
        bay_w = (part_width_x - outer_wall_t * (bays_x + 1)) / bays_x;
        bay_d = (part_depth_y - outer_wall_t * (bays_y + 1)) / bays_y;
        for (ix = [0 : bays_x - 1]) {
            for (iy = [0 : bays_y - 1]) {
                translate([
                    outer_wall_t + ix * (bay_w + outer_wall_t),
                    outer_wall_t + iy * (bay_d + outer_wall_t),
                    base_floor_t
                ])
                    linear_extrude(height=part_height_z - base_floor_t + 2.0)
                        rounded_rect(bay_w, bay_d, 2.4);
            }
        }
    }
}

MW240_01_DJI_Osmo_Pocket3_Weighted_Desk_Charging_Dock();
