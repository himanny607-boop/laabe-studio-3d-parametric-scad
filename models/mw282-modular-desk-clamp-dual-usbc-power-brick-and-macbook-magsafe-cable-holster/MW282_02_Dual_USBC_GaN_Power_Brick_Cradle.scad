// ============================================================================
// MW282 -- Dual-USB-C 140W GaN Power Brick Ventilated Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 108 x 92 x 44 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "108 x 92 x 44 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [108, 0], [108, 44], [98, 44], [98, 14], [60, 14], [60, 38], [50, 38], [50, 14], [10, 14], [10, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
