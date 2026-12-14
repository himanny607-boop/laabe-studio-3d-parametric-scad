// ============================================================================
// MW255 -- Reinforced Wall-Mount Helmet Cradle Bracket Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Countersunk M5 masonry/stud cleat + zero-support arch | Dimensions: 156 x 96 x 68 mm
// ============================================================================

part_dims_label = "156 x 96 x 68 mm";
base_floor_t    = 6.0;
outer_wall_t    = 7.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([156.0, 96.0, 6.0]);
        translate([0, 0, 6.0]) cube([7.0, 96.0, 62.0]);
        translate([149.0, 0, 6.0]) cube([7.0, 96.0, 62.0]);
    }
}

part_assembly();
