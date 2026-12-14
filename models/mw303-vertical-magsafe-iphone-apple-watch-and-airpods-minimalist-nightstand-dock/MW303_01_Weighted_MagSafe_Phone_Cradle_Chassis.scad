// ============================================================================
// MW303 -- MagSafe Phone Chassis
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 148 x 96 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "148 x 96 x 42 mm";
extrude_depth_y = 96.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [148, 0], [148, 42], [132, 42], [132, 14], [92, 14], [92, 34], [56, 34], [56, 14], [16, 14], [16, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
