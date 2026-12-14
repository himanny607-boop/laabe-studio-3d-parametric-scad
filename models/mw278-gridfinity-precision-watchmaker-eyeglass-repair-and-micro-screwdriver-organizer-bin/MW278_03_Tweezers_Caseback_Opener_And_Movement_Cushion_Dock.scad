// ============================================================================
// MW278 -- Antimagnetic Tweezers, Caseback Opener & Movement Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dedicated pocket dock for brass tweezers, Jaxa wrench & 40mm watch movement cushion | Dimensions: 84 x 84 x 34 mm
// ============================================================================

part_dims_label = "84 x 84 x 34 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[2, 0], [82, 0], [84, 4], [84, 34], [68, 34], [68, 14], [48, 14], [48, 34], [34, 34], [34, 18], [14, 18], [14, 34], [0, 34], [0, 4]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
