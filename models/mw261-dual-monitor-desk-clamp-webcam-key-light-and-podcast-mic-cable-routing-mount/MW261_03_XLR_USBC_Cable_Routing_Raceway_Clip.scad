// ============================================================================
// MW261 -- Dual-Monitor XLR & USB-C Snap Cable Routing Raceway
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dual 8mm XLR + 5mm USB-C retention raceway | Dimensions: 140 x 48 x 24 mm
// ============================================================================

part_dims_label = "140 x 48 x 24 mm";
extrude_depth_y = 48.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [140, 0], [140, 24], [130, 24], [130, 6], [76, 6], [76, 20], [64, 20], [64, 6], [10, 6], [10, 24], [0, 24]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
