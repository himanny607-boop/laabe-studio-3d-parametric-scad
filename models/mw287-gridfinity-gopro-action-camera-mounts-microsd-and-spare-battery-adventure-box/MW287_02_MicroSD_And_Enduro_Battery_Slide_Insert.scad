// ============================================================================
// MW287 -- MicroSD & Enduro Battery Slide Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 82 x 120 x 36 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "82 x 120 x 36 mm";
extrude_depth_y = 120.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [82, 0], [82, 36], [68, 36], [68, 10], [46, 10], [46, 30], [36, 30], [36, 10], [14, 10], [14, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
