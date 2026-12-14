// ============================================================================
// MW281 -- Spring-Bar Tool & 10x Loupe Gridfinity Slot Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 84 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 84 x 34 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 34], [116, 34], [116, 16], [96, 16], [96, 28], [86, 28], [86, 14], [48, 14], [48, 28], [38, 28], [38, 16], [10, 16], [10, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
