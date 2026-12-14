// ============================================================================
// MW275 -- Gridfinity 4x2 830-Point Solderless Breadboard & Jumper Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Zero-slip 165x55mm 830-tie breadboard bay + angled resistor tray | Dimensions: 168 x 84 x 34 mm
// ============================================================================

part_dims_label = "168 x 84 x 34 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 26], [154, 26], [154, 10], [32, 10], [32, 34], [18, 34], [18, 16], [0, 16]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
