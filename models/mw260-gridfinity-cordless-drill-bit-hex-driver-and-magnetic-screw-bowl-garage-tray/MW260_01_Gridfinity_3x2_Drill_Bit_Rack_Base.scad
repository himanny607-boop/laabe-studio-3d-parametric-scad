// ============================================================================
// MW260 -- Gridfinity 3x2 Cordless Drill Bit & Impact Sleeve Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Holds 24x 1/4-in hex impact bits + 12x HSS bits | Dimensions: 126 x 84 x 38 mm
// ============================================================================

part_dims_label = "126 x 84 x 38 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 38], [118, 38], [118, 16], [92, 16], [92, 8], [34, 8], [34, 16], [8, 16], [8, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
