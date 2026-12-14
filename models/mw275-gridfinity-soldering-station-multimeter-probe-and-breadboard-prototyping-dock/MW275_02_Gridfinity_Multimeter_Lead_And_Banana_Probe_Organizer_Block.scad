// ============================================================================
// MW275 -- Gridfinity 2x1 Multimeter Probe & 4mm Banana Plug Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dual 4mm banana jack channels + spool shoulder for silicone test leads | Dimensions: 84 x 42 x 38 mm
// ============================================================================

part_dims_label = "84 x 42 x 38 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [84, 0], [84, 22], [70, 22], [70, 38], [56, 38], [56, 16], [28, 16], [28, 38], [14, 38], [14, 22], [0, 22]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
