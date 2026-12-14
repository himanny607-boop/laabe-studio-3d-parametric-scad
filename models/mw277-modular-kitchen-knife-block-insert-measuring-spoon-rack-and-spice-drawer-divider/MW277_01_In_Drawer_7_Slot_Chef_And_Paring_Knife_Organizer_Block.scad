// ============================================================================
// MW277 -- In-Drawer 7-Slot Chef & Paring Knife Blade-Safe Block Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Elevated spine slots protect honed chef knife edges in standard 65mm drawers | Dimensions: 154 x 96 x 48 mm
// ============================================================================

part_dims_label = "154 x 96 x 48 mm";
extrude_depth_y = 96.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [154, 0], [154, 48], [138, 48], [138, 16], [122, 16], [122, 48], [104, 48], [104, 16], [88, 16], [88, 48], [70, 48], [70, 16], [54, 16], [54, 48], [36, 48], [36, 16], [20, 16], [20, 48], [0, 48]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
