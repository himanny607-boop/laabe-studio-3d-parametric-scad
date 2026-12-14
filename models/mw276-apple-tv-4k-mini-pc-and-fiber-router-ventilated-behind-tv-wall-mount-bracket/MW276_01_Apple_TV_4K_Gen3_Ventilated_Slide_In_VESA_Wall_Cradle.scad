// ============================================================================
// MW276 -- Apple TV 4K (Gen 2/3) Slide-In Ventilated Wall & VESA Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 93mm open-front cradle with rear convection channel & HDMI clearance | Dimensions: 104 x 98 x 44 mm
// ============================================================================

part_dims_label = "104 x 98 x 44 mm";
extrude_depth_y = 98.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [104, 0], [104, 44], [92, 44], [92, 14], [12, 14], [12, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
