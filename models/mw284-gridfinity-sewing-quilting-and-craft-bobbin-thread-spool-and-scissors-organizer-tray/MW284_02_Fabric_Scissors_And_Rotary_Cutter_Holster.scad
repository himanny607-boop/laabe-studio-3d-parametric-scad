// ============================================================================
// MW284 -- Scissors & Rotary Cutter Holster
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 64 x 56 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 64 x 56 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 56], [142, 56], [136, 22], [96, 22], [90, 56], [72, 56], [66, 16], [28, 16], [22, 56], [0, 56]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
