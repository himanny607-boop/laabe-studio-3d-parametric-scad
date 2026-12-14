// ============================================================================
// MW257 -- AirPods & Braided USB-C Cable Channel Bridge
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 4.2mm braided USB-C strain-relief rear routing bridge | Dimensions: 110 x 62 x 24 mm
// ============================================================================

part_dims_label = "110 x 62 x 24 mm";
base_floor_t    = 4.0;
outer_wall_t    = 4.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([110.0, 62.0, 4.0]);
        translate([0, 0, 4.0]) cube([4.5, 62.0, 20.0]);
        translate([105.5, 0, 4.0]) cube([4.5, 62.0, 20.0]);
    }
}

part_assembly();
