// ============================================================================
// MW266 -- Precision ESD Tweezer & 50g Solder Spool Riser Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Angled zero-overhang saddle for 3x ESD tweezers + solder spool axle | Dimensions: 124 x 42 x 56 mm
// ============================================================================

part_dims_label = "124 x 42 x 56 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [124, 0], [124, 56], [110, 56], [110, 18], [72, 18], [72, 46], [58, 46], [58, 18], [16, 18], [16, 56], [0, 56]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
