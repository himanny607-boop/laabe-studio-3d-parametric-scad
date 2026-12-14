// ============================================================================
// MW264 -- Snap-Fit 14-Slot Brush & Hobby Knife Holster Rail
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Tool-free snap rail for fine detail brushes | Dimensions: 224 x 44 x 52 mm
// ============================================================================

part_dims_label = "224 x 44 x 52 mm";
extrude_depth_y = 44.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [224, 0], [224, 52], [208, 52], [208, 12], [16, 12], [16, 52], [0, 52]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
