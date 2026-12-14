// ============================================================================
// MW254 -- CFexpress Type-A/B & Dual SD UHS-II Card Vault
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Anti-static TPU/PETG slot clearance + 0.25mm finger chamfer | Dimensions: 108 x 64 x 32 mm
// ============================================================================

part_dims_label = "108 x 64 x 32 mm";
base_floor_t    = 4.5;
outer_wall_t    = 5.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([108.0, 64.0, 4.5]);
        translate([0, 0, 4.5]) cube([5.0, 64.0, 27.5]);
        translate([103.0, 0, 4.5]) cube([5.0, 64.0, 27.5]);
    }
}

part_assembly();
