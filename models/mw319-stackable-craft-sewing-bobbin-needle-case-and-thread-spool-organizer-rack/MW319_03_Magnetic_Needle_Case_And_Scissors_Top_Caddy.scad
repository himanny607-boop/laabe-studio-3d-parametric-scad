// ============================================================================
// MW319 -- Needle Case & Shears Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 140 x 88 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "140 x 88 x 32 mm";
extrude_depth_y = 88.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [140, 0], [140, 32], [128, 32], [128, 10], [74, 10], [74, 28], [66, 28], [66, 10], [12, 10], [12, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
