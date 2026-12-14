// ============================================================================
// MW290 -- Solder Spool, Flux Syringe & Tweezers Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 84 x 64 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 84 x 64 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 64], [114, 64], [114, 14], [46, 14], [46, 52], [36, 52], [36, 14], [12, 14], [12, 64], [0, 64]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
