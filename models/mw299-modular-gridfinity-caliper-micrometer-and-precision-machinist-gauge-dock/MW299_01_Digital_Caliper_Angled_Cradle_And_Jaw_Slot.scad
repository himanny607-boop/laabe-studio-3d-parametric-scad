// ============================================================================
// MW299 -- Digital Caliper Angled Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 84 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 42], [146, 42], [146, 14], [92, 14], [92, 34], [76, 34], [76, 12], [18, 12], [18, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
