// ============================================================================
// MW262 -- Minimalist Entryway Catch-All Wall Shelf Body
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Concealed French-cleat mount + deep EDC lip | Dimensions: 210 x 96 x 34 mm
// ============================================================================

part_dims_label = "210 x 96 x 34 mm";
extrude_depth_y = 96.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [210, 0], [210, 34], [202, 34], [202, 8], [12, 8], [12, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
