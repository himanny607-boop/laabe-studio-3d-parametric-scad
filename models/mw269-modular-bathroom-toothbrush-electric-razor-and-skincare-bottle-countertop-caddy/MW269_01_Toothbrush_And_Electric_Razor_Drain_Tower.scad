// ============================================================================
// MW269 -- Dual Electric Toothbrush & Philips/Braun Razor Drain-Slot Tower
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits Oral-B iO, Sonicare & electric shaver handles with open rear airflow channel | Dimensions: 124 x 84 x 46 mm
// ============================================================================

part_dims_label = "124 x 84 x 46 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [124, 0], [124, 46], [104, 46], [104, 14], [76, 14], [76, 34], [48, 34], [48, 14], [20, 14], [20, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
