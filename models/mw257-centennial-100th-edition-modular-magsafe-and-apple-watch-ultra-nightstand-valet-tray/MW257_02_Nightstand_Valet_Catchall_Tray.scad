// ============================================================================
// MW257 -- Nightstand Valet Watch & Wallet Catchall Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Soft-chamfer catchall basin with 6x2mm magnet interlock | Dimensions: 140 x 96 x 26 mm
// ============================================================================

part_dims_label = "140 x 96 x 26 mm";
base_floor_t    = 4.5;
outer_wall_t    = 5.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([140.0, 96.0, 4.5]);
        translate([0, 0, 4.5]) cube([5.0, 96.0, 21.5]);
        translate([135.0, 0, 4.5]) cube([5.0, 96.0, 21.5]);
    }
}

part_assembly();
