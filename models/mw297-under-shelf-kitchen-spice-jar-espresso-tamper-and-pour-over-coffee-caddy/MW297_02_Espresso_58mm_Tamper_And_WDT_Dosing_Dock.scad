// ============================================================================
// MW297 -- 58mm Tamper & WDT Dosing Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 110 x 36 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 110 x 36 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [164, 0], [164, 36], [150, 36], [150, 10], [88, 10], [88, 28], [76, 28], [76, 10], [14, 10], [14, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
