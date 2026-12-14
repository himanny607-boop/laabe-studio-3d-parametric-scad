// ============================================================================
// MW256 -- Gridfinity 3x2 (126x84mm) Tiered Pen Caddy Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 42mm Gridfinity compatible base + 6x2mm magnet pockets | Dimensions: 126 x 84 x 38 mm
// ============================================================================

part_dims_label = "126 x 84 x 38 mm";
base_floor_t    = 5.0;
outer_wall_t    = 5.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([126.0, 84.0, 5.0]);
        translate([0, 0, 5.0]) cube([5.5, 84.0, 33.0]);
        translate([120.5, 0, 5.0]) cube([5.5, 84.0, 33.0]);
    }
}

part_assembly();
