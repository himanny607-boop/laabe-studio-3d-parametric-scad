// ============================================================================
// MW251 -- AMS Lite Spool Desiccant Core Cylinder
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 54mm ID spool hub vented silica core + twist flange | Dimensions: 54 x 54 x 66 mm
// ============================================================================

part_dims_label = "54 x 54 x 66 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([54, 54, 4.0]);
        translate([6, 6, 4.0]) cube([42, 8, 62.0]);
        translate([6, 40, 4.0]) cube([42, 8, 62.0]);
        translate([6, 14, 4.0]) cube([8, 26, 62.0]);
        translate([40, 14, 4.0]) cube([8, 26, 62.0]);
    }
}

part_assembly();
