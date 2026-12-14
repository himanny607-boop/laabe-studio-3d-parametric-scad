// ============================================================================
// MW292 -- Dual SD & CFexpress Type-B Card Organizer Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 96 x 28 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 96 x 28 mm";
extrude_depth_y = 96.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [164, 0], [164, 28], [154, 28], [154, 8], [110, 8], [110, 24], [102, 24], [102, 8], [62, 8], [62, 24], [54, 24], [54, 8], [10, 8], [10, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
