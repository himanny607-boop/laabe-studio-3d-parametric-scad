// ============================================================================
// MW316 -- Coffee-Pod Drawer Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 160 x 120 x 44 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "160 x 120 x 44 mm";
extrude_depth_y = 120.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [160, 0], [160, 44], [148, 44], [148, 14], [104, 14], [104, 44], [96, 44], [96, 14], [12, 14], [12, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
