// ============================================================================
// MW251 -- Rectangular Hygrometer Front Pod
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 45x26mm digital hygrometer bezel + airflow vents | Dimensions: 72 x 52 x 34 mm
// ============================================================================

part_dims_label = "72 x 52 x 34 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([72, 52, 3.6]);
        translate([0, 0, 3.6]) cube([72, 6, 30.4]);
        translate([0, 46, 3.6]) cube([72, 6, 30.4]);
        translate([0, 6, 3.6]) cube([8, 40, 30.4]);
        translate([64, 6, 3.6]) cube([8, 40, 30.4]);
    }
}

part_assembly();
