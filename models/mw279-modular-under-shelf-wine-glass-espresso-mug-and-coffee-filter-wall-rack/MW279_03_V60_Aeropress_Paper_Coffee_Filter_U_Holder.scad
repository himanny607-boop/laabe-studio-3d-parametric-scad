// ============================================================================
// MW279 -- V60 02 & AeroPress Dual-Bay Paper Coffee Filter Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dual-compartment counter or wall caddy keeping unbleached & AeroPress filters dust-free | Dimensions: 140 x 72 x 52 mm
// ============================================================================

part_dims_label = "140 x 72 x 52 mm";
extrude_depth_y = 72.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [140, 0], [140, 52], [128, 52], [128, 12], [76, 12], [76, 46], [64, 46], [64, 12], [12, 12], [12, 52], [0, 52]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
