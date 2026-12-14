// ============================================================================
// MW282 -- MacBook MagSafe 3 & Braided USB-C Cable Holster
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 114 x 56 x 46 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "114 x 56 x 46 mm";
extrude_depth_y = 56.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [114, 0], [114, 46], [102, 46], [102, 18], [80, 18], [80, 34], [68, 34], [68, 16], [46, 16], [46, 34], [34, 34], [34, 18], [12, 18], [12, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
