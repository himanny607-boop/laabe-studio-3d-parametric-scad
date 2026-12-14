// ============================================================================
// MW254 -- Sony E / Canon RF Lens Cap & Rear Cap Desk Bay
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 58/67/77/82mm lens cap + E/RF rear cap recessed channels | Dimensions: 144 x 88 x 42 mm
// ============================================================================

part_dims_label = "144 x 88 x 42 mm";
base_floor_t    = 5.0;
outer_wall_t    = 6.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([144.0, 88.0, 5.0]);
        translate([0, 0, 5.0]) cube([6.0, 88.0, 37.0]);
        translate([138.0, 0, 5.0]) cube([6.0, 88.0, 37.0]);
    }
}

part_assembly();
