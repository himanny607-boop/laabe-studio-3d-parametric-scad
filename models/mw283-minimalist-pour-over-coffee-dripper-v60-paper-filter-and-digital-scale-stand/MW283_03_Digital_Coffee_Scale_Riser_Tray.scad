// ============================================================================
// MW283 -- Digital Barista Scale & Dosing Cup Drip Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 156 x 142 x 26 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "156 x 142 x 26 mm";
extrude_depth_y = 142.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [156, 0], [156, 26], [146, 26], [146, 10], [10, 10], [10, 26], [0, 26]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
