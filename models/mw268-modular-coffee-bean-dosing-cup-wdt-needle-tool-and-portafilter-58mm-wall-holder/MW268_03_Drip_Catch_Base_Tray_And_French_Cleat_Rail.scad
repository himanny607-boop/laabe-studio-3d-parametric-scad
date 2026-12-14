// ============================================================================
// MW268 -- Removable Coffee Grounds Drip Tray & Modular French Cleat Rail
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Slide-on wall rail + washable coffee chaff catch tray | Dimensions: 210 x 64 x 20 mm
// ============================================================================

part_dims_label = "210 x 64 x 20 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [210, 0], [210, 20], [196, 20], [196, 6], [14, 6], [14, 20], [0, 20]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
