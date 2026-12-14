// ============================================================================
// MW301 -- Dual 20V Battery Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 180 x 92 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "180 x 92 x 38 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [180, 0], [180, 38], [164, 38], [164, 12], [98, 12], [98, 34], [82, 34], [82, 12], [16, 12], [16, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
