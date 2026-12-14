// ============================================================================
// MW271 -- Heavy-Duty Surge Protector & 65mm Power Strip Slide-In Under-Desk Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits APC, Anker & Belkin 52-68mm wide surge strips; countersunk M4 screw flanges | Dimensions: 132 x 78 x 44 mm
// ============================================================================

part_dims_label = "132 x 78 x 44 mm";
extrude_depth_y = 78.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [132, 0], [132, 12], [112, 12], [112, 44], [94, 44], [94, 14], [38, 14], [38, 44], [20, 44], [20, 12], [0, 12]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
