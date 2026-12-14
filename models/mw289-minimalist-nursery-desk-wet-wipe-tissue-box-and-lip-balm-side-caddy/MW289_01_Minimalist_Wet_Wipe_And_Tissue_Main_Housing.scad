// ============================================================================
// MW289 -- Minimalist Wet-Wipe & Tissue Main Housing
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 196 x 128 x 78 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "196 x 128 x 78 mm";
extrude_depth_y = 128.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [196, 0], [196, 78], [182, 78], [182, 10], [14, 10], [14, 78], [0, 78]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
