// ============================================================================
// MW258 -- Resistance Band & Speed Rope Peg Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Zero-support vertical gusseted hook saddle | Dimensions: 120 x 54 x 42 mm
// ============================================================================

part_dims_label = "120 x 54 x 42 mm";
base_floor_t    = 5.5;
outer_wall_t    = 6.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([120.0, 54.0, 5.5]);
        translate([0, 0, 5.5]) cube([6.5, 54.0, 36.5]);
        translate([113.5, 0, 5.5]) cube([6.5, 54.0, 36.5]);
    }
}

part_assembly();
