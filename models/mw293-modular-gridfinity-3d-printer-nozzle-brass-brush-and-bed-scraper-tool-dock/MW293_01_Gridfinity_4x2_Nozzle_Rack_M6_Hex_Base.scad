// ============================================================================
// MW293 -- Gridfinity 4x2 Nozzle Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 84 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 84 x 34 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 34], [158, 34], [158, 12], [118, 12], [118, 28], [110, 28], [110, 12], [58, 12], [58, 28], [50, 28], [50, 12], [10, 12], [10, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
