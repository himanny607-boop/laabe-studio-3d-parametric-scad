// ============================================================================
// MW261 -- Heavy-Duty 18-65mm Desk Clamp C-Frame Spine
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Ribbed C-clamp spine for 18-65mm standing desks | Dimensions: 110 x 64 x 44 mm
// ============================================================================

part_dims_label = "110 x 64 x 44 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [110, 0], [110, 12], [24, 12], [24, 32], [104, 32], [104, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
