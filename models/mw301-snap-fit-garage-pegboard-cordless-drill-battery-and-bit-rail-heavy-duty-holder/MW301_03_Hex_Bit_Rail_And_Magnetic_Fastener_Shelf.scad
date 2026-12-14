// ============================================================================
// MW301 -- Hex Bit Rail & Shelf
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 172 x 76 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "172 x 76 x 32 mm";
extrude_depth_y = 76.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [172, 0], [172, 32], [156, 32], [156, 10], [118, 10], [118, 26], [104, 26], [104, 10], [68, 10], [68, 26], [54, 26], [54, 10], [16, 10], [16, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
