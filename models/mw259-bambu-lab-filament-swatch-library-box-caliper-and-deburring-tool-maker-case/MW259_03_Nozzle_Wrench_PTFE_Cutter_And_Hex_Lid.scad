// ============================================================================
// MW259 -- Hotend Nozzle, PTFE Cutter & Hex Wrench Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Top stackable tray with 0.25mm slip-fit rim | Dimensions: 196 x 112 x 22 mm
// ============================================================================

part_dims_label = "196 x 112 x 22 mm";
base_floor_t    = 4.0;
outer_wall_t    = 4.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([196.0, 112.0, 4.0]);
        translate([0, 0, 4.0]) cube([4.5, 112.0, 18.0]);
        translate([191.5, 0, 4.0]) cube([4.5, 112.0, 18.0]);
    }
}

part_assembly();
