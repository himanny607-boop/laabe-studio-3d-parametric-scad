// ============================================================================
// MW259 -- 150mm Digital Caliper & Deburring Tool Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Nesting insert for Mitutoyo/generic 150mm caliper + NB1100 | Dimensions: 186 x 84 x 28 mm
// ============================================================================

part_dims_label = "186 x 84 x 28 mm";
base_floor_t    = 4.0;
outer_wall_t    = 4.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([186.0, 84.0, 4.0]);
        translate([0, 0, 4.0]) cube([4.5, 84.0, 24.0]);
        translate([181.5, 0, 4.0]) cube([4.5, 84.0, 24.0]);
    }
}

part_assembly();
