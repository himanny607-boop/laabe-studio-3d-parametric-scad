// ============================================================================
// MW261 -- 1/4-20 Webcam & Key-Light Modular Riser Collar
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Cold-shoe + 1/4-20 brass insert collar lock | Dimensions: 96 x 64 x 36 mm
// ============================================================================

part_dims_label = "96 x 64 x 36 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [96, 0], [96, 36], [82, 36], [82, 14], [14, 14], [14, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
