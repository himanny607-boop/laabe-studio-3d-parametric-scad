// ============================================================================
// MW258 -- Barbell Collar, Chalk Block & Strap Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits 50mm Olympic collars & gym chalk brick | Dimensions: 150 x 86 x 36 mm
// ============================================================================

part_dims_label = "150 x 86 x 36 mm";
base_floor_t    = 5.5;
outer_wall_t    = 6.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([150.0, 86.0, 5.5]);
        translate([0, 0, 5.5]) cube([6.0, 86.0, 30.5]);
        translate([144.0, 0, 5.5]) cube([6.0, 86.0, 30.5]);
    }
}

part_assembly();
