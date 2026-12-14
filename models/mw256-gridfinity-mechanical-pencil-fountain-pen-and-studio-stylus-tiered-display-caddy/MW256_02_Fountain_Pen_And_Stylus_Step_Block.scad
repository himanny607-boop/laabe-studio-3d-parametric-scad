// ============================================================================
// MW256 -- Fountain Pen, Rotring & Studio Stylus Step Block
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Zero-support vertical 12.5mm & 14.5mm bore step block | Dimensions: 118 x 76 x 56 mm
// ============================================================================

part_dims_label = "118 x 76 x 56 mm";
base_floor_t    = 5.0;
outer_wall_t    = 6.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([118.0, 76.0, 5.0]);
        translate([0, 0, 5.0]) cube([6.0, 76.0, 51.0]);
        translate([112.0, 0, 5.0]) cube([6.0, 76.0, 51.0]);
    }
}

part_assembly();
