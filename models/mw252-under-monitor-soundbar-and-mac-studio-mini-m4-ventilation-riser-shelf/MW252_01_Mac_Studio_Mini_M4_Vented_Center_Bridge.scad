// ============================================================================
// MW252 -- Mac Studio / Mini M4 Vented Center Bridge
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 197x197mm studio footprint + slotted intake plinth | Dimensions: 210 x 198 x 48 mm
// ============================================================================

part_dims_label = "210 x 198 x 48 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([210, 198, 6.0]);
        translate([0, 0, 6.0]) cube([18, 198, 42.0]);
        translate([192, 0, 6.0]) cube([18, 198, 42.0]);
        translate([18, 18, 6.0]) cube([174, 18, 18.0]);
    }
}

part_assembly();
