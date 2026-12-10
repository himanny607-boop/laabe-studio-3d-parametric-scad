// MW20: Bambu A1 / A1 Mini Toolhead & Spool Side Organizer (Parametric OpenSCAD)
// Support-free, zero-hardware snap-fit maintenance caddy by Laabe Studio

organizer_len = 116;      // mm
organizer_depth = 44;     // mm
organizer_height = 64;    // mm
wall_thickness = 3.2;     // mm
clearance = 0.25;         // mm fit tolerance (verify with tolerance_test_strip_5min.stl)

module side_tool_organizer() {
    difference() {
        cube([organizer_len, organizer_depth, organizer_height]);
        // 4 Hex wrench blind wells (H2.5, H2.0, H1.5, H1.27)
        translate([14, 14, 20]) cylinder(h=46, r=4.2 + clearance, $fn=24);
        translate([26, 14, 22]) cylinder(h=44, r=3.8 + clearance, $fn=24);
        translate([14, 30, 24]) cylinder(h=42, r=3.4 + clearance, $fn=24);
        translate([26, 30, 26]) cylinder(h=40, r=3.0 + clearance, $fn=24);
        // Flush cutter U-slot bay
        translate([38, 10, 14]) cube([30, 24, 52]);
        // Lubricant grease tube bay
        translate([82, 22, 12]) cylinder(h=54, r=10.5 + clearance, $fn=36);
        // Spare silicone sock tray
        translate([96, 10, 34]) cube([14, 24, 32]);
        // Underside rail registration channel
        translate([20, 18, -0.1]) cube([76, 8, 2.1]);
    }
}

side_tool_organizer();
