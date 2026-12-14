// ============================================================================
// MW275 -- Gridfinity 2x2 Pinecil/TS101 Soldering Iron & Brass Wool Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits 16mm USB-C soldering iron barrel + 52mm brass sponge cup | Dimensions: 84 x 84 x 46 mm
// ============================================================================

part_dims_label = "84 x 84 x 46 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [84, 0], [84, 46], [68, 46], [68, 18], [44, 18], [44, 38], [30, 38], [30, 16], [14, 16], [14, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
