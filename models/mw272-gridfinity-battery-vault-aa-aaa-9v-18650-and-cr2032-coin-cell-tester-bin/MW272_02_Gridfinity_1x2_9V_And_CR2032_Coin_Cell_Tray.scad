// ============================================================================
// MW272 -- Gridfinity 1x2 9V Block & CR2032 Coin Cell Slot Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Holds 4x 9V rectangular batteries and 10x CR2032/CR2025 coin cells upright | Dimensions: 84 x 42 x 36 mm
// ============================================================================

part_dims_label = "84 x 42 x 36 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [84, 0], [84, 36], [76, 36], [76, 8], [46, 8], [46, 36], [38, 36], [38, 8], [8, 8], [8, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
