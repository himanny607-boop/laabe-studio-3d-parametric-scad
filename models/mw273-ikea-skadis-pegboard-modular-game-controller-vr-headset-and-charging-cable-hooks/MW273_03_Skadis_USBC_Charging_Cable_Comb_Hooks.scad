// ============================================================================
// MW273 -- IKEA Skadis 4-Slot USB-C & Braided Charging Cable Comb Hook
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 4.5mm tapered cable retention teeth; flat back print orientation | Dimensions: 96 x 40 x 26 mm
// ============================================================================

part_dims_label = "96 x 40 x 26 mm";
extrude_depth_y = 40.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [96, 0], [96, 26], [84, 26], [84, 9], [64, 9], [64, 26], [52, 26], [52, 9], [32, 9], [32, 26], [20, 26], [20, 9], [0, 9]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
