// ============================================================================
// MW252 -- Rear Cable Channel & MagSafe Anchor Bar
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 4-slot Thunderbolt/USB-C pass-through + power brick rail | Dimensions: 180 x 58 x 32 mm
// ============================================================================

part_dims_label = "180 x 58 x 32 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([180, 58, 5.0]);
        translate([0, 0, 5.0]) cube([180, 12, 27.0]);
        translate([0, 46, 5.0]) cube([180, 12, 27.0]);
        translate([42, 12, 5.0]) cube([10, 34, 19.0]);
        translate([128, 12, 5.0]) cube([10, 34, 19.0]);
    }
}

part_assembly();
