// ============================================================================
// MW323 -- Gridfinity 4x2 Caliper Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 84 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 42], [154, 42], [154, 14], [116, 14], [116, 34], [108, 34], [108, 14], [60, 14], [60, 34], [52, 34], [52, 14], [14, 14], [14, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
