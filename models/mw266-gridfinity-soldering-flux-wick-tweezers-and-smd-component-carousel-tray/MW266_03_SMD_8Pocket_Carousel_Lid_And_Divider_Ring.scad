// ============================================================================
// MW266 -- SMD 0603/0805 8-Pocket Component Carousel Tray & Retaining Ring
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Low-profile stepped pocket tray for SMD reels, caps & resistors | Dimensions: 136 x 136 x 24 mm
// ============================================================================

part_dims_label = "136 x 136 x 24 mm";
extrude_depth_y = 136.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [136, 0], [136, 24], [122, 24], [122, 8], [92, 8], [92, 20], [80, 20], [80, 8], [56, 8], [56, 20], [44, 20], [44, 8], [14, 8], [14, 24], [0, 24]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
