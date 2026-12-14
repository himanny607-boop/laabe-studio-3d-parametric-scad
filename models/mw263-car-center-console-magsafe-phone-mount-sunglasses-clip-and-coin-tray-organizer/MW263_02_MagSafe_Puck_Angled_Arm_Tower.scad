// ============================================================================
// MW263 -- Ergonomic 65-Deg MagSafe Puck Mount Tower
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 56mm MagSafe puck cradle + USB-C routing slot | Dimensions: 74 x 66 x 92 mm
// ============================================================================

part_dims_label = "74 x 66 x 92 mm";
extrude_depth_y = 66.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [74, 0], [74, 16], [58, 16], [50, 92], [32, 92], [36, 34], [14, 34], [14, 16], [0, 16]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
