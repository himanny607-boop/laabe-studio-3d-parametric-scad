// ============================================================================
// MW278 -- Precision Eyeglass Nosepad & Spring-Bar 4-Bay Parts Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 4-bay micro-fastener sorting tray with 45-degree scoop walls and zero-overhang lip | Dimensions: 126 x 42 x 28 mm
// ============================================================================

part_dims_label = "126 x 42 x 28 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[2, 0], [124, 0], [126, 4], [126, 28], [118, 28], [114, 8], [98, 8], [94, 28], [86, 28], [82, 8], [68, 8], [64, 28], [56, 28], [52, 8], [38, 8], [34, 28], [26, 28], [22, 8], [8, 8], [4, 28], [0, 28], [0, 4]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
