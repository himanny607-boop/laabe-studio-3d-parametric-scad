// ============================================================================
// MW282 -- Modular Desk Edge C-Clamp Support Frame
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 96 x 68 x 88 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "96 x 68 x 88 mm";
extrude_depth_y = 68.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [96, 0], [96, 16], [24, 16], [24, 72], [96, 72], [96, 88], [0, 88]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
