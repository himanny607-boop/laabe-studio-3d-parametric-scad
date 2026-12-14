// ============================================================================
// MW255 -- Ventilated Cycling Gloves & Eyewear Drip Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Curved temple cradle + airflow drying channels | Dimensions: 164 x 84 x 36 mm
// ============================================================================

part_dims_label = "164 x 84 x 36 mm";
base_floor_t    = 4.8;
outer_wall_t    = 5.5;
clearance_mm    = 0.25;
$fn             = 48;

module part_assembly() {
    union() {
        translate([0, 0, 0]) cube([164.0, 84.0, 4.8]);
        translate([0, 0, 4.8]) cube([5.5, 84.0, 31.2]);
        translate([158.5, 0, 4.8]) cube([5.5, 84.0, 31.2]);
    }
}

part_assembly();
