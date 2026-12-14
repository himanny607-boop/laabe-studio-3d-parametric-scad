// ============================================================================
// MW271 -- Laptop GaN / Monitor Power Brick Under-Mount Retainer & Edge Guide
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Open-ended frame for passive brick cooling under standing desks | Dimensions: 148 x 68 x 30 mm
// ============================================================================

part_dims_label = "148 x 68 x 30 mm";
extrude_depth_y = 68.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [148, 0], [148, 30], [130, 30], [130, 10], [18, 10], [18, 30], [0, 30]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
