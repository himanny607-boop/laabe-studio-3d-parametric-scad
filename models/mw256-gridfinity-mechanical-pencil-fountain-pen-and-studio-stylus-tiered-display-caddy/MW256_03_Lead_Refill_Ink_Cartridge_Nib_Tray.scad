// ============================================================================
// MW256 -- 0.5mm Lead Refill, Ink Cartridge & Spare Nib Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 1x3 Gridfinity front-row scoop tray + 0.25mm clearance | Dimensions: 126 x 42 x 28 mm
// ============================================================================

part_dims_label = "126 x 42 x 28 mm";
base_floor_t    = 4.2;
outer_wall_t    = 4.8;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([126.0, 42.0, 4.2]);
        translate([0, 0, 4.2]) cube([4.8, 42.0, 23.8]);
        translate([121.2, 0, 4.2]) cube([4.8, 42.0, 23.8]);
    }
}

part_assembly();
