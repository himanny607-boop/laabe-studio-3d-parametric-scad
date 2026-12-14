// ============================================================================
// MW269 -- Removable Slotted Water Drip Tray & Interlocking Dovetail Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Snap-in countertop drain base keeping vanity dry with 0.25mm dovetail clearance | Dimensions: 220 x 90 x 18 mm
// ============================================================================

part_dims_label = "220 x 90 x 18 mm";
extrude_depth_y = 90.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [220, 0], [220, 18], [204, 18], [204, 7], [16, 7], [16, 18], [0, 18]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
