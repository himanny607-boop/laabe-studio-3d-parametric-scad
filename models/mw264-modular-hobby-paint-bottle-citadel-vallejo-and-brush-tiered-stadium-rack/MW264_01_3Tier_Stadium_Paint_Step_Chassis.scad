// ============================================================================
// MW264 -- 3-Tier Stadium Step Chassis (Citadel 33mm / Vallejo 26mm)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 3 stepped tiers for 18+ dropper/pot bottles | Dimensions: 224 x 148 x 68 mm
// ============================================================================

part_dims_label = "224 x 148 x 68 mm";
extrude_depth_y = 148.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [224, 0], [224, 68], [154, 68], [154, 46], [82, 46], [82, 24], [12, 24], [12, 10], [0, 10]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
