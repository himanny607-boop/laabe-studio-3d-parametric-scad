// ============================================================================
// MW291 -- Under-Desk Mac Studio Ventilated Chassis Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 214 x 198 x 112 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "214 x 198 x 112 mm";
extrude_depth_y = 198.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [214, 0], [214, 112], [194, 112], [194, 102], [202, 102], [202, 12], [12, 12], [12, 102], [20, 102], [20, 112], [0, 112]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
