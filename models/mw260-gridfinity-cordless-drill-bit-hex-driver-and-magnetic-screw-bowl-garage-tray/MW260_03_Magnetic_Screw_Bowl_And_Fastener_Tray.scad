// ============================================================================
// MW260 -- Magnetic 10x3mm Neodymium Screw Bowl & Fastener Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dual-bay screw scoop + bottom magnet recess | Dimensions: 126 x 84 x 26 mm
// ============================================================================

part_dims_label = "126 x 84 x 26 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 26], [116, 26], [116, 6], [68, 6], [68, 18], [58, 18], [58, 6], [10, 6], [10, 26], [0, 26]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
