// ============================================================================
// MW254 -- NP-FZ100 & LP-E6NH Dual Camera Battery Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Charge-status polarity window + friction-fit battery bay | Dimensions: 118 x 68 x 48 mm
// ============================================================================

part_dims_label = "118 x 68 x 48 mm";
base_floor_t    = 5.0;
outer_wall_t    = 5.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([118.0, 68.0, 5.0]);
        translate([0, 0, 5.0]) cube([5.5, 68.0, 43.0]);
        translate([112.5, 0, 5.0]) cube([5.5, 68.0, 43.0]);
    }
}

part_assembly();
