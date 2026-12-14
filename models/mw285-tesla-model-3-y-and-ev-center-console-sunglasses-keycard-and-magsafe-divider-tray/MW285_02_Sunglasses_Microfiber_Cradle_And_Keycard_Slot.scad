// ============================================================================
// MW285 -- Sunglasses & Keycard Slot
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 74 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 74 x 38 mm";
extrude_depth_y = 74.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [164, 0], [164, 38], [144, 38], [138, 12], [44, 12], [38, 38], [26, 38], [22, 8], [14, 8], [10, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
