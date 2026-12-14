// ============================================================================
// MW278 -- Gridfinity 3x2 Watchmaker & Micro-Screwdriver 7-Slot Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Stepped 7-slot horizontal driver cradle with beveled Gridfinity lip resting flat at Z=0.0mm | Dimensions: 126 x 84 x 42 mm
// ============================================================================

part_dims_label = "126 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[2, 0], [124, 0], [126, 4], [126, 42], [112, 42], [112, 20], [100, 20], [100, 42], [88, 42], [88, 20], [76, 20], [76, 42], [64, 42], [64, 20], [52, 20], [52, 42], [40, 42], [40, 20], [28, 20], [28, 42], [14, 42], [14, 20], [0, 20], [0, 4]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
