// ============================================================================
// MW306 -- GaN Power-Brick Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 132 x 74 x 44 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "132 x 74 x 44 mm";
extrude_depth_y = 74.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [132, 0], [132, 44], [112, 44], [112, 34], [120, 34], [120, 12], [12, 12], [12, 34], [20, 34], [20, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
