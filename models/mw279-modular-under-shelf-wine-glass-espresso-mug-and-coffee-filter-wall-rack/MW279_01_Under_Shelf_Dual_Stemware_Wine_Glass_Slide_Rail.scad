// ============================================================================
// MW279 -- Under-Shelf Dual-Track Bordeaux & Champagne Stemware Rail
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Printed flat at Z=0.0mm with dual 26mm-flared base channels for standard 18-22mm cabinets | Dimensions: 160 x 110 x 36 mm
// ============================================================================

part_dims_label = "160 x 110 x 36 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [160, 0], [160, 36], [142, 36], [136, 14], [114, 14], [108, 36], [88, 36], [88, 12], [72, 12], [72, 36], [52, 36], [46, 14], [24, 14], [18, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
