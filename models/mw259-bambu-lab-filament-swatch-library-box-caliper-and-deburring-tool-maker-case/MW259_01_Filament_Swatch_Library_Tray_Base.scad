// ============================================================================
// MW259 -- 36-Slot Bambu Filament Swatch Library Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Holds 36x standard 24x24x2mm Bambu filament swatches | Dimensions: 196 x 112 x 40 mm
// ============================================================================

part_dims_label = "196 x 112 x 40 mm";
base_floor_t    = 4.5;
outer_wall_t    = 5.0;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([196.0, 112.0, 4.5]);
        translate([0, 0, 4.5]) cube([5.0, 112.0, 35.5]);
        translate([191.0, 0, 4.5]) cube([5.0, 112.0, 35.5]);
    }
}

part_assembly();
