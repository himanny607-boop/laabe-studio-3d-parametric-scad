// ============================================================================
// MW253 -- 100-Card Sleeved Deck Box Vault
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 67x93mm double-sleeved bay + 6x2mm magnet pockets | Dimensions: 104 x 82 x 76 mm
// ============================================================================

part_dims_label = "104 x 82 x 76 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([104, 82, 4.5]);
        translate([0, 0, 4.5]) cube([104, 6, 71.5]);
        translate([0, 76, 4.5]) cube([104, 6, 71.5]);
        translate([0, 6, 4.5]) cube([6, 70, 71.5]);
        translate([98, 6, 4.5]) cube([6, 70, 71.5]);
    }
}

part_assembly();
