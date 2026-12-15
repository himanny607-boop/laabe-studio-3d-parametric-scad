// ============================================================================
// MW320 -- Propeller & Spare Blade Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 156 x 110 x 24 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "156 x 110 x 24 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [156, 0], [156, 24], [144, 24], [144, 8], [106, 8], [106, 20], [98, 20], [98, 8], [58, 8], [58, 20], [50, 20], [50, 8], [12, 8], [12, 24], [0, 24]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
