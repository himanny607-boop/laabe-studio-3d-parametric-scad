// ============================================================================
// MW302 -- Blade Disposal Vault
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 84 x 84 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "84 x 84 x 34 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [84, 0], [84, 34], [70, 34], [70, 12], [46, 12], [46, 28], [38, 28], [38, 12], [14, 12], [14, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
