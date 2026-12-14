// ============================================================================
// MW273 -- IKEA Skadis Dual-Prong Game Controller Cradle (PS5 / Xbox / Switch Pro)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Prints sideways flat on bed (Z=0.0mm) with 5mm Skadis locking hook profile | Dimensions: 116 x 64 x 52 mm
// ============================================================================

part_dims_label = "116 x 64 x 52 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [116, 0], [116, 12], [98, 12], [98, 52], [86, 52], [86, 14], [24, 14], [24, 46], [12, 46], [12, 12], [0, 12]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
