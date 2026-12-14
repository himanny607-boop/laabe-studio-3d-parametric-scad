// ============================================================================
// MW299 -- Dial Indicator & Gauge Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 84 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 84 x 34 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 34], [152, 34], [152, 10], [114, 10], [114, 28], [100, 28], [100, 10], [62, 10], [62, 28], [48, 28], [48, 10], [16, 10], [16, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
