// ============================================================================
// MW325 -- Spice-Packet Base Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 184 x 140 x 46 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "184 x 140 x 46 mm";
extrude_depth_y = 140.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [184, 0], [184, 46], [174, 46], [174, 8], [126, 8], [126, 38], [118, 38], [118, 8], [66, 8], [66, 38], [58, 38], [58, 8], [10, 8], [10, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
