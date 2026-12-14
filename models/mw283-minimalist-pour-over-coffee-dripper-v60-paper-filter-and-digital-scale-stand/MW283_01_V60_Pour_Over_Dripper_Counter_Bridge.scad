// ============================================================================
// MW283 -- V60 Pour-Over Dripper Countertop Bridge Stand
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 136 x 142 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 136 x 142 mm";
extrude_depth_y = 136.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [26, 0], [26, 124], [138, 124], [138, 0], [164, 0], [164, 142], [116, 142], [104, 132], [60, 132], [48, 142], [0, 142]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
