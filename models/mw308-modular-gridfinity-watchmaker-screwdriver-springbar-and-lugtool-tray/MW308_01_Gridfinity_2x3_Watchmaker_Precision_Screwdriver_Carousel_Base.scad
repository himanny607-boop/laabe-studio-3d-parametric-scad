// ============================================================================
// MW308 -- Screwdriver Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 84 x 36 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 84 x 36 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 36], [114, 36], [114, 14], [90, 14], [90, 32], [78, 32], [78, 14], [54, 14], [54, 32], [42, 32], [42, 14], [12, 14], [12, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
