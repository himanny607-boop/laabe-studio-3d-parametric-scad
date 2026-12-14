// ============================================================================
// MW274 -- 76x76mm (3x3 inch) Sticky Note Low-Friction Dispenser Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Thumb-scoop front cutout for single-hand sticky note pull | Dimensions: 92 x 92 x 32 mm
// ============================================================================

part_dims_label = "92 x 92 x 32 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [92, 0], [92, 32], [82, 32], [82, 7], [10, 7], [10, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
