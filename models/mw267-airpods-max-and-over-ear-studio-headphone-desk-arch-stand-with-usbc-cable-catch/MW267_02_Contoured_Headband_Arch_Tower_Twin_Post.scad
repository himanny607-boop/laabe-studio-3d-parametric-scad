// ============================================================================
// MW267 -- Contoured Headband Arch Tower Twin Spine
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Prints flat on side face at Z=0 with zero overhang bridges | Dimensions: 48 x 28 x 228 mm
// ============================================================================

part_dims_label = "48 x 28 x 228 mm";
extrude_depth_y = 28.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [48, 0], [48, 228], [32, 228], [32, 34], [16, 34], [16, 228], [0, 228]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
