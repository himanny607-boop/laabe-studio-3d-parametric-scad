// ============================================================================
// MW322 -- Triple Pen & Marker Sleeve
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 148 x 96 x 28 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "148 x 96 x 28 mm";
extrude_depth_y = 96.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [148, 0], [148, 28], [136, 28], [136, 8], [100, 8], [100, 22], [92, 22], [92, 8], [56, 8], [56, 22], [48, 22], [48, 8], [12, 8], [12, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
