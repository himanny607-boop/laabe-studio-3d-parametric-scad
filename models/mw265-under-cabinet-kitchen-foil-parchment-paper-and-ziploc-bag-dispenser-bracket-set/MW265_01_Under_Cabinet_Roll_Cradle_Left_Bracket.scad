// ============================================================================
// MW265 -- Under-Cabinet Dual-Roll J-Cradle Left Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits standard 12-inch foil & parchment boxes | Dimensions: 186 x 32 x 74 mm
// ============================================================================

part_dims_label = "186 x 32 x 74 mm";
extrude_depth_y = 32.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [186, 0], [186, 74], [172, 74], [172, 12], [100, 12], [100, 44], [86, 44], [86, 12], [14, 12], [14, 74], [0, 74]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
