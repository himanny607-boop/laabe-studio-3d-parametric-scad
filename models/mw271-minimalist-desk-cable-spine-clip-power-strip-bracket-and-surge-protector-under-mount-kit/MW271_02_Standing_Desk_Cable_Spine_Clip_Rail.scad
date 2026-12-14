// ============================================================================
// MW271 -- Standing Desk Dual-Channel Cable Spine Snap Clip & Routing Rail
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Separates AC mains from USB-C/DisplayPort lines along sit-stand legs | Dimensions: 110 x 64 x 34 mm
// ============================================================================

part_dims_label = "110 x 64 x 34 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [110, 0], [110, 34], [94, 34], [94, 10], [62, 10], [62, 28], [48, 28], [48, 10], [16, 10], [16, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
