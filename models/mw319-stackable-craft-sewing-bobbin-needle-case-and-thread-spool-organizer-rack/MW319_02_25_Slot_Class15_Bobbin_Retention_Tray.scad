// ============================================================================
// MW319 -- Class-15 Bobbin Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 108 x 26 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 108 x 26 mm";
extrude_depth_y = 108.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [164, 0], [164, 26], [152, 26], [152, 8], [110, 8], [110, 22], [102, 22], [102, 8], [62, 8], [62, 22], [54, 22], [54, 8], [12, 8], [12, 26], [0, 26]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
