// ============================================================================
// MW312 -- Coin & Toll Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 180 x 92 x 26 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "180 x 92 x 26 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [180, 0], [180, 26], [166, 26], [166, 9], [104, 9], [104, 22], [90, 22], [90, 9], [14, 9], [14, 26], [0, 26]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
