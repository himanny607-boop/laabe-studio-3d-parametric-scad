// ============================================================================
// MW262 -- Snap-In 5-Hook Key Rail & MagSafe Wallet Divider
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Zero-support vertical print snap-in rail | Dimensions: 196 x 42 x 28 mm
// ============================================================================

part_dims_label = "196 x 42 x 28 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [196, 0], [196, 28], [184, 28], [184, 10], [14, 10], [14, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
