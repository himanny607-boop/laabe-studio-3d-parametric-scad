// ============================================================================
// MW300 -- Stream Deck & Mixer Bay
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 188 x 118 x 54 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "188 x 118 x 54 mm";
extrude_depth_y = 118.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [188, 0], [188, 54], [170, 54], [170, 22], [102, 22], [102, 44], [86, 44], [86, 14], [18, 14], [18, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
