// ============================================================================
// MW301 -- Cordless Drill Holster
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 98 x 44 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 98 x 44 mm";
extrude_depth_y = 98.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [164, 0], [164, 44], [146, 44], [146, 14], [102, 14], [102, 36], [62, 36], [62, 14], [18, 14], [18, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
