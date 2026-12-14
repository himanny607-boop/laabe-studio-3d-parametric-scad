// ============================================================================
// MW305 -- 3x2 Dropper Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 84 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 42], [116, 42], [116, 24], [88, 24], [88, 42], [78, 42], [78, 16], [48, 16], [48, 34], [38, 34], [38, 10], [10, 10], [10, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
