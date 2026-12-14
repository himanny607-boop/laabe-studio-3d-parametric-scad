// ============================================================================
// MW286 -- Under-Drawer USB-C Hub Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 156 x 104 x 52 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "156 x 104 x 52 mm";
extrude_depth_y = 104.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [156, 0], [156, 52], [136, 52], [136, 14], [20, 14], [20, 52], [0, 52]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
