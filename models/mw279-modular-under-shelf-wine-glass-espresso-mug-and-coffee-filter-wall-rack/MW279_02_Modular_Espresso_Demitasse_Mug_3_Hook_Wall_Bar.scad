// ============================================================================
// MW279 -- Modular Espresso Demitasse Mug 3-Hook Wall Bar
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Horizontal-extruded 3-hook geometry prints completely flat with zero supports | Dimensions: 168 x 38 x 44 mm
// ============================================================================

part_dims_label = "168 x 38 x 44 mm";
extrude_depth_y = 38.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 44], [154, 44], [154, 16], [132, 16], [132, 36], [114, 36], [114, 16], [92, 16], [92, 44], [76, 44], [76, 16], [54, 16], [54, 36], [36, 36], [36, 16], [14, 16], [14, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
