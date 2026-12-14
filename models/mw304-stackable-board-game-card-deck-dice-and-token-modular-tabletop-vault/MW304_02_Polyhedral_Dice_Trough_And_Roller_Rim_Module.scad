// ============================================================================
// MW304 -- Dice Trough & Roller Rim
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 152 x 88 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "152 x 88 x 34 mm";
extrude_depth_y = 88.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [152, 0], [152, 34], [138, 34], [138, 10], [100, 10], [100, 26], [88, 26], [88, 10], [50, 10], [50, 26], [38, 26], [38, 10], [14, 10], [14, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
