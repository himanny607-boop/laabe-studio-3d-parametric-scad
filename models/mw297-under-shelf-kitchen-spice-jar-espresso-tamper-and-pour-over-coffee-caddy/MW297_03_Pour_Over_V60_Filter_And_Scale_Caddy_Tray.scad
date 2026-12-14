// ============================================================================
// MW297 -- Pour-Over V60 Filter & Scale Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 194 x 128 x 40 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "194 x 128 x 40 mm";
extrude_depth_y = 128.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [194, 0], [194, 40], [182, 40], [182, 10], [104, 10], [104, 34], [92, 34], [92, 10], [12, 10], [12, 40], [0, 40]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
