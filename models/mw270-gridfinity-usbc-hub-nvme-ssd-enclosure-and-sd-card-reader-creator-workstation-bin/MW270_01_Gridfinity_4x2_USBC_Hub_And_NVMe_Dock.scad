// ============================================================================
// MW270 -- Gridfinity 4x2 Caldigit/Anker USB-C Hub & Dual NVMe SSD Thermal Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 168x84mm Gridfinity footprint with airflow rib clearance for 10Gbps/40Gbps NVMe enclosures | Dimensions: 168 x 84 x 36 mm
// ============================================================================

part_dims_label = "168 x 84 x 36 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 36], [152, 36], [152, 11], [106, 11], [106, 26], [92, 26], [92, 11], [16, 11], [16, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
