// ============================================================================
// MW307 -- Wallet & Glasses Shelf
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 196 x 88 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "196 x 88 x 38 mm";
extrude_depth_y = 88.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [196, 0], [196, 38], [184, 38], [184, 12], [108, 12], [108, 30], [96, 30], [96, 12], [12, 12], [12, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
