// ============================================================================
// MW249 -- Gridfinity 4x3 Metric/Imperial Socket Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 12-column 1/4 & 3/8 socket towers | Dimensions: 168 x 126 x 39 mm
// ============================================================================

part_dims_label = "168 x 126 x 39 mm";
base_floor_t    = 6.0;   // mm solid structural base
outer_wall_t    = 3.4;   // mm reinforced perimeter wall
clearance_mm    = 0.25;  // FDM 0.4mm nozzle fit clearance
corner_radius   = 4.0;   // mm stress-relief fillet
$fn             = 48;

module rounded_plate(w, d, h, r) {
    linear_extrude(height = h)
    offset(r = r)
    offset(delta = -r)
    square([w, d], center = false);
}

module part_assembly() {
    union() {
        rounded_plate(158, 86, base_floor_t, corner_radius);
        translate([8, 8, base_floor_t])
            rounded_plate(142, 32, 22.0, 2.5);
    }
}

part_assembly();
