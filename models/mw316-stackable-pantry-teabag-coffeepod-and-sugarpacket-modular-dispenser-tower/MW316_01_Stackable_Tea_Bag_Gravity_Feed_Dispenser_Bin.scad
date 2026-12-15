// ============================================================================
// MW316 -- Tea-Bag Dispenser Bin
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 160 x 92 x 68 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "160 x 92 x 68 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [160, 0], [160, 68], [148, 68], [148, 16], [84, 16], [84, 68], [76, 68], [76, 16], [12, 16], [12, 68], [0, 68]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
