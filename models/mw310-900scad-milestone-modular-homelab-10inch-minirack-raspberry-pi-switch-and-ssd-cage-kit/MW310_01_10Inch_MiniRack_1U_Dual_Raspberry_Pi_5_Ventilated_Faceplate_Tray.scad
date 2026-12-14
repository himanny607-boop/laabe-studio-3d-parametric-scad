// ============================================================================
// MW310 -- 10in Dual Pi Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 254 x 118 x 44 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "254 x 118 x 44 mm";
extrude_depth_y = 118.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [254, 0], [254, 44], [240, 44], [240, 12], [133, 12], [133, 36], [121, 36], [121, 12], [14, 12], [14, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
