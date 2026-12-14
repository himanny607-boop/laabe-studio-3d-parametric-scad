// ============================================================================
// MW270 -- Gridfinity Rear Thunderbolt Cable Channel & Strain-Relief Guide Bar
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Flush-bottom cable routing bar preventing hub lift during single-hand unplug | Dimensions: 168 x 42 x 22 mm
// ============================================================================

part_dims_label = "168 x 42 x 22 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 22], [148, 22], [148, 9], [20, 9], [20, 22], [0, 22]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
