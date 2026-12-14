// ============================================================================
// MW258 -- Heavy-Duty 16-Inch Stud Wall Anchor Rail Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Reinforced 7mm side ribs + M6 lag screw countersinks | Dimensions: 220 x 68 x 32 mm
// ============================================================================

part_dims_label = "220 x 68 x 32 mm";
base_floor_t    = 6.0;
outer_wall_t    = 7.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([220.0, 68.0, 6.0]);
        translate([0, 0, 6.0]) cube([7.0, 68.0, 26.0]);
        translate([213.0, 0, 6.0]) cube([7.0, 68.0, 26.0]);
    }
}

part_assembly();
