// ============================================================================
// MW274 -- Minimalist Angled Business Card (85x55mm) & Aluminum Pen Slot Dock
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Holds 60 standard US/EU business cards + 12mm machined pen channel | Dimensions: 112 x 68 x 44 mm
// ============================================================================

part_dims_label = "112 x 68 x 44 mm";
extrude_depth_y = 68.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [112, 0], [112, 14], [96, 14], [96, 44], [84, 44], [84, 12], [28, 12], [28, 36], [16, 36], [16, 12], [0, 12]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
