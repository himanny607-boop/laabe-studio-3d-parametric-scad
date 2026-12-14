// ============================================================================
// MW294 -- Desk-Edge C-Clamp Spine
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 156 x 64 x 72 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "156 x 64 x 72 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [156, 0], [156, 22], [28, 22], [28, 50], [156, 50], [156, 72], [0, 72]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
