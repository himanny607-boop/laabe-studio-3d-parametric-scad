// ============================================================================
// MW298 -- AirTag Recess & Snap Lid Frame
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 174 x 112 x 22 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "174 x 112 x 22 mm";
extrude_depth_y = 112.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [174, 0], [174, 22], [162, 22], [162, 8], [92, 8], [92, 16], [82, 16], [82, 8], [12, 8], [12, 22], [0, 22]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
