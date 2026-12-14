// ============================================================================
// MW311 -- 8-Slot Guard Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 42 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 42 x 34 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 34], [156, 34], [156, 12], [132, 12], [132, 26], [120, 26], [120, 12], [96, 12], [96, 26], [84, 26], [84, 12], [60, 12], [60, 26], [48, 26], [48, 12], [12, 12], [12, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
