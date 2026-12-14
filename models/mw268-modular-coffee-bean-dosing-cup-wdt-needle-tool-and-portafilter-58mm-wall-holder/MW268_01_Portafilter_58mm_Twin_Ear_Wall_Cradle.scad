// ============================================================================
// MW268 -- 58mm Espresso Portafilter Twin-Ear Wall Cradle Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits E61, Breville Dual Boiler, Flair 58 & La Marzocco 58mm ears | Dimensions: 116 x 88 x 38 mm
// ============================================================================

part_dims_label = "116 x 88 x 38 mm";
extrude_depth_y = 88.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [116, 0], [116, 38], [98, 38], [98, 12], [76, 12], [76, 30], [40, 30], [40, 12], [18, 12], [18, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
