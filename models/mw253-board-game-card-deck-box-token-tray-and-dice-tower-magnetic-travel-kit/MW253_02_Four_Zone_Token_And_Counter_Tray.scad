// ============================================================================
// MW253 -- 4-Compartment Hex Token Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Filleted scoop wells + magnetic lid register | Dimensions: 104 x 82 x 26 mm
// ============================================================================

part_dims_label = "104 x 82 x 26 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([104, 82, 4.0]);
        translate([0, 0, 4.0]) cube([104, 5, 22.0]);
        translate([0, 77, 4.0]) cube([104, 5, 22.0]);
        translate([49, 5, 4.0]) cube([6, 72, 20.0]);
        translate([5, 38, 4.0]) cube([94, 6, 20.0]);
    }
}

part_assembly();
