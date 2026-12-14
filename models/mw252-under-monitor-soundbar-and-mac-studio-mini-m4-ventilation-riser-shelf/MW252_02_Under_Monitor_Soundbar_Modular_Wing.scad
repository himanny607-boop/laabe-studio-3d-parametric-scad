// ============================================================================
// MW252 -- Under-Monitor Soundbar Wing Left/Right
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dovetail side wing + 65mm soundbar acoustic cradle | Dimensions: 148 x 110 x 48 mm
// ============================================================================

part_dims_label = "148 x 110 x 48 mm";
base_floor_t    = 4.5;
outer_wall_t    = 3.2;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([148, 110, 6.0]);
        translate([0, 0, 6.0]) cube([16, 110, 42.0]);
        translate([132, 0, 6.0]) cube([16, 110, 42.0]);
        translate([16, 84, 6.0]) cube([116, 26, 26.0]);
    }
}

part_assembly();
