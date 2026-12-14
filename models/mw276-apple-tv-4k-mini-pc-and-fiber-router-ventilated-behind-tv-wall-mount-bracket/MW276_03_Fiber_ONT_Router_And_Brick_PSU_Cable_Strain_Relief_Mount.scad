// ============================================================================
// MW276 -- Fiber ONT Modem & 65W/90W Power Brick Strain-Relief Wall Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dual bay separator isolates power brick heat from fiber transceiver | Dimensions: 136 x 76 x 46 mm
// ============================================================================

part_dims_label = "136 x 76 x 46 mm";
extrude_depth_y = 76.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [136, 0], [136, 36], [122, 36], [122, 14], [82, 14], [82, 46], [68, 46], [68, 14], [14, 14], [14, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
