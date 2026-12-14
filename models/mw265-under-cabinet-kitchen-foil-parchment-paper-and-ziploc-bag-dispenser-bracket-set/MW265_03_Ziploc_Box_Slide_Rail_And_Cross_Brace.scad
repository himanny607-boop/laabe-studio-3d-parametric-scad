// ============================================================================
// MW265 -- Interlocking Ziploc Bag Box Slide Rail & Cross Brace
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Supports gallon/quart/sandwich bag cartons | Dimensions: 212 x 42 x 26 mm
// ============================================================================

part_dims_label = "212 x 42 x 26 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [212, 0], [212, 26], [198, 26], [198, 8], [14, 8], [14, 26], [0, 26]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
