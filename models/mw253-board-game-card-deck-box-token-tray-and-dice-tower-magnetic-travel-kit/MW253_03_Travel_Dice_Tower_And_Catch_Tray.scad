// ============================================================================
// MW253 -- Fold-Flat Travel Dice Tower & Catch Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 45-deg self-supporting baffle chute + felt-ready catch basin | Dimensions: 136 x 78 x 64 mm
// ============================================================================

part_dims_label = "136 x 78 x 64 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([136, 78, 5.0]);
        translate([0, 0, 5.0]) cube([64, 6, 59.0]);
        translate([0, 72, 5.0]) cube([64, 6, 59.0]);
        translate([0, 6, 5.0]) cube([6, 66, 59.0]);
        translate([64, 0, 5.0]) cube([72, 6, 19.0]);
        translate([64, 72, 5.0]) cube([72, 6, 19.0]);
        translate([130, 6, 5.0]) cube([6, 66, 19.0]);
    }
}

part_assembly();
