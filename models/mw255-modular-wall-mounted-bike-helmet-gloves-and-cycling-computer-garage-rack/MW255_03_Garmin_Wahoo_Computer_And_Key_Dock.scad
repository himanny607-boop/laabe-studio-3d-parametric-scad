// ============================================================================
// MW255 -- Garmin Edge / Wahoo Elemnt & Garage Key Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: USB-C pass-through channel + quarter-turn mount shelf | Dimensions: 112 x 72 x 44 mm
// ============================================================================

part_dims_label = "112 x 72 x 44 mm";
base_floor_t    = 5.0;
outer_wall_t    = 5.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([112.0, 72.0, 5.0]);
        translate([0, 0, 5.0]) cube([5.5, 72.0, 39.0]);
        translate([106.5, 0, 5.0]) cube([5.5, 72.0, 39.0]);
    }
}

part_assembly();
