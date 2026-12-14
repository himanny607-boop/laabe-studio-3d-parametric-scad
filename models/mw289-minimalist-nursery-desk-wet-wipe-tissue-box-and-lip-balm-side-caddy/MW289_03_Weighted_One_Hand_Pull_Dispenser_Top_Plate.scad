// ============================================================================
// MW289 -- Weighted One-Hand Pull Dispenser Top Plate
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 188 x 120 x 14 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "188 x 120 x 14 mm";
extrude_depth_y = 120.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [188, 0], [188, 14], [140, 14], [140, 6], [48, 6], [48, 14], [0, 14]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
