// ============================================================================
// MW310 -- Switch Snap Shelf
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 254 x 132 x 44 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "254 x 132 x 44 mm";
extrude_depth_y = 132.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [254, 0], [254, 44], [238, 44], [238, 14], [190, 14], [190, 26], [178, 26], [178, 14], [76, 14], [76, 26], [64, 26], [64, 14], [16, 14], [16, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
