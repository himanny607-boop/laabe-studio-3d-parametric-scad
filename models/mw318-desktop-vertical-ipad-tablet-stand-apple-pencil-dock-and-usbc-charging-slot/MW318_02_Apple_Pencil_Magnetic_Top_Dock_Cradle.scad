// ============================================================================
// MW318 -- Apple Pencil Dock Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 144 x 44 x 28 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "144 x 44 x 28 mm";
extrude_depth_y = 44.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [144, 0], [144, 28], [128, 28], [128, 12], [76, 12], [76, 24], [68, 24], [68, 12], [16, 12], [16, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
