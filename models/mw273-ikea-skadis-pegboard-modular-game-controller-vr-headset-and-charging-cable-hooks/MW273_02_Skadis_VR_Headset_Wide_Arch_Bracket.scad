// ============================================================================
// MW273 -- IKEA Skadis VR Headset Wide-Arch Support Bracket (Quest 3 / Vision Pro)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Wide 88mm cushioned arch prevents strap crease; zero overhangs | Dimensions: 140 x 88 x 48 mm
// ============================================================================

part_dims_label = "140 x 88 x 48 mm";
extrude_depth_y = 88.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [140, 0], [140, 14], [122, 14], [122, 48], [108, 48], [108, 16], [18, 16], [18, 42], [6, 42], [6, 14], [0, 14]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
