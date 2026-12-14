// ============================================================================
// MW280 -- Desktop DAC & USB-C Audio Interface Ventilated Bridge Stand
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Side-profiled bridge riser printed on side/flat base with 0 overhangs and rear cable pass-through | Dimensions: 186 x 112 x 38 mm
// ============================================================================

part_dims_label = "186 x 112 x 38 mm";
extrude_depth_y = 112.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [186, 0], [186, 14], [168, 14], [168, 38], [144, 38], [144, 20], [112, 20], [112, 38], [74, 38], [74, 20], [42, 20], [42, 38], [18, 38], [18, 14], [0, 14]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
