// ============================================================================
// MW276 -- Mini PC / Intel NUC / Thin Client Airflow Wall Mount Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Raised central airflow rib keeps bottom intake cool behind OLED TVs | Dimensions: 142 x 110 x 52 mm
// ============================================================================

part_dims_label = "142 x 110 x 52 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [142, 0], [142, 52], [128, 52], [128, 16], [78, 16], [78, 24], [64, 24], [64, 16], [14, 16], [14, 52], [0, 52]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
