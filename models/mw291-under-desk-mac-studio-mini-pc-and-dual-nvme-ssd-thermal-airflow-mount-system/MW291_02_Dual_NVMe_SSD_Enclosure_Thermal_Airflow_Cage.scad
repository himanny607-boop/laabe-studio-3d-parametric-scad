// ============================================================================
// MW291 -- Dual NVMe SSD Enclosure Thermal Airflow Cage
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 132 x 116 x 46 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "132 x 116 x 46 mm";
extrude_depth_y = 116.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [132, 0], [132, 46], [122, 46], [122, 10], [70, 10], [70, 42], [62, 42], [62, 10], [10, 10], [10, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
