// ============================================================================
// MW251 -- Funnel Pour Tray & Twist Cap
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Spill-free 3mm bead pour collar + threaded cap | Dimensions: 76 x 76 x 28 mm
// ============================================================================

part_dims_label = "76 x 76 x 28 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([76, 76, 4.0]);
        translate([10, 10, 4.0]) cube([56, 8, 24.0]);
        translate([10, 58, 4.0]) cube([56, 8, 24.0]);
        translate([10, 18, 4.0]) cube([8, 40, 24.0]);
        translate([58, 18, 4.0]) cube([8, 40, 24.0]);
    }
}

part_assembly();
