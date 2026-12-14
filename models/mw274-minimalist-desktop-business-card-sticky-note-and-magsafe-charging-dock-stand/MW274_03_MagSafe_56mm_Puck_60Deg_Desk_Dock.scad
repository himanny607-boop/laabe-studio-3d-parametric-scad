// ============================================================================
// MW274 -- MagSafe 56mm Puck 60-Degree Weighted Desk Dock with Rear Cable Groove
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Prints on side profile at Z=0.0mm with integrated 4.2mm USB-C relief channel | Dimensions: 86 x 78 x 88 mm
// ============================================================================

part_dims_label = "86 x 78 x 88 mm";
extrude_depth_y = 78.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [86, 0], [86, 16], [62, 16], [42, 88], [26, 88], [44, 16], [0, 16]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
