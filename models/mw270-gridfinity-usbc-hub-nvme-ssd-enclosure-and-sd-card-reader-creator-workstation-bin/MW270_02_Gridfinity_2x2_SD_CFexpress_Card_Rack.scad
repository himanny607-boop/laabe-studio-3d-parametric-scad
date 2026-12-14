// ============================================================================
// MW270 -- Gridfinity 2x2 SDXC, MicroSD & CFexpress Type-B Angled Card Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 84x84mm stepped vertical slots with finger relief cutouts | Dimensions: 84 x 84 x 32 mm
// ============================================================================

part_dims_label = "84 x 84 x 32 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [84, 0], [84, 32], [68, 32], [68, 14], [48, 14], [48, 24], [36, 24], [36, 14], [16, 14], [16, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
