// ============================================================================
// MW280 -- 10-Degree Studio Monitor Acoustic Decoupling Wedge (Right + Cable Slot)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Matched right-channel 10-degree studio monitor wedge with integrated rear XLR routing notch | Dimensions: 175 x 145 x 54 mm
// ============================================================================

part_dims_label = "175 x 145 x 54 mm";
extrude_depth_y = 145.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [175, 0], [175, 54], [159, 54], [159, 45], [135, 40], [125, 44], [117, 36], [93, 32], [85, 36], [75, 28], [51, 24], [41, 28], [33, 20], [10, 16], [10, 22], [0, 22]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
