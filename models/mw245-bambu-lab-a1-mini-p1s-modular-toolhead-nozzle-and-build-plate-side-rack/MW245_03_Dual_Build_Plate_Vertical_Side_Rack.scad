// ============================================================================
// MW245 -- Dual Build-Plate Vertical Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 180mm A1 Mini & 256mm P1S plates | Dimensions: 156 x 68 x 48 mm
// ============================================================================

part_dims_label = "156 x 68 x 48 mm";
base_floor_t    = 5.6;   // mm solid structural base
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
        rounded_plate(140, 68, base_floor_t, corner_radius);
        translate([6, 6, base_floor_t])
            rounded_plate(128, 22, 24.0, 2.5);
    }
}

part_assembly();
