// ============================================================================
// MW321 -- Dual XLR Cable Hook Rail
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 152 x 92 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "152 x 92 x 32 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [152, 0], [152, 32], [140, 32], [140, 10], [104, 10], [104, 26], [96, 26], [96, 10], [56, 10], [56, 26], [48, 26], [48, 10], [12, 10], [12, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
