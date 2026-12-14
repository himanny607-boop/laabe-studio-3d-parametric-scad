// ============================================================================
// MW298 -- USB-C Cable Spool & SD Slot Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 174 x 112 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "174 x 112 x 32 mm";
extrude_depth_y = 112.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [174, 0], [174, 32], [162, 32], [162, 8], [116, 8], [116, 24], [106, 24], [106, 8], [64, 8], [64, 24], [54, 24], [54, 8], [12, 8], [12, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
