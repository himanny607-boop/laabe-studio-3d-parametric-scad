// ============================================================================
// MW325 -- Bouillon Cube Dispenser
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 144 x 112 x 40 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "144 x 112 x 40 mm";
extrude_depth_y = 112.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [144, 0], [144, 40], [134, 40], [134, 10], [96, 10], [96, 32], [88, 32], [88, 10], [56, 10], [56, 32], [48, 32], [48, 10], [10, 10], [10, 40], [0, 40]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
