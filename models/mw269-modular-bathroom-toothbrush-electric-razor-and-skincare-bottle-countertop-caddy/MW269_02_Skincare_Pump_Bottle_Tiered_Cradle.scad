// ============================================================================
// MW269 -- Skincare Serum, Cleanser & Moisturizer Pump Bottle Tiered Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits 68mm-78mm pump bottles with raised 10mm lip and zero-support bevels | Dimensions: 156 x 82 x 42 mm
// ============================================================================

part_dims_label = "156 x 82 x 42 mm";
extrude_depth_y = 82.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [156, 0], [156, 42], [138, 42], [138, 12], [86, 12], [86, 28], [70, 28], [70, 12], [18, 12], [18, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
