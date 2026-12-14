// ============================================================================
// MW309 -- Puck-Screen Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 136 x 64 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "136 x 64 x 34 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [136, 0], [136, 34], [124, 34], [124, 12], [92, 12], [92, 30], [80, 30], [80, 12], [56, 12], [56, 30], [44, 30], [44, 12], [12, 12], [12, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
