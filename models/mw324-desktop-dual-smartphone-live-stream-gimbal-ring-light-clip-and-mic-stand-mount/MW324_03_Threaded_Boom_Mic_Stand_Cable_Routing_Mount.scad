// ============================================================================
// MW324 -- Mic Stand Cable Mount
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 108 x 64 x 40 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "108 x 64 x 40 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [108, 0], [108, 40], [94, 40], [94, 10], [60, 10], [60, 30], [48, 30], [48, 10], [14, 10], [14, 40], [0, 40]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
