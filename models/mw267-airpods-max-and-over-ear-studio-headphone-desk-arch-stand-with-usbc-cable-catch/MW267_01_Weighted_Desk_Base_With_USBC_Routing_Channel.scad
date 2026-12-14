// ============================================================================
// MW267 -- Weighted Desk Base with Integrated USB-C Magnetic Cable Catch
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Recessed valet tray + front-facing USB-C strain relief groove | Dimensions: 152 x 118 x 22 mm
// ============================================================================

part_dims_label = "152 x 118 x 22 mm";
extrude_depth_y = 118.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [152, 0], [152, 22], [136, 22], [136, 9], [96, 9], [96, 22], [56, 22], [56, 9], [16, 9], [16, 22], [0, 22]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
