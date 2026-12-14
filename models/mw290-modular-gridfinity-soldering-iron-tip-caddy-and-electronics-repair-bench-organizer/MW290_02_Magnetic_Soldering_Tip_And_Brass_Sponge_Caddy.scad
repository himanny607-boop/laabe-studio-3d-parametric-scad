// ============================================================================
// MW290 -- Magnetic Soldering Tip & Brass Sponge Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 84 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 42], [116, 42], [116, 12], [68, 12], [68, 34], [58, 34], [58, 12], [10, 12], [10, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
