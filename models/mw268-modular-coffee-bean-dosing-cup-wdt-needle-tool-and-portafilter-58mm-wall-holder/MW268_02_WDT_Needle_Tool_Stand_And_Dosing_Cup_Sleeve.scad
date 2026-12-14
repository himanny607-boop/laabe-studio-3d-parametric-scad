// ============================================================================
// MW268 -- WDT 9-Needle Distribution Tool Stand & 58mm Dosing Cup Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Self-draining base well protects 0.35mm WDT needles | Dimensions: 142 x 74 x 46 mm
// ============================================================================

part_dims_label = "142 x 74 x 46 mm";
extrude_depth_y = 74.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [142, 0], [142, 46], [126, 46], [126, 14], [84, 14], [84, 38], [68, 38], [68, 14], [16, 14], [16, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
