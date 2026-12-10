// MW40 Part 2: Ventilated 100W-240W Power Brick Under-Desk Sling
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
sling_w = 168.0; sling_d = 78.0; sling_h = 42.0; flange = 20.0;

module mw40_power_brick_sling() {
    difference() {
        union() {
            translate([flange, 0, 0]) cube([sling_w - 2*flange, sling_d, sling_h]);
            translate([0, 0, 26.0]) cube([flange, sling_d, 9.0]);
            translate([sling_w - flange, 0, 26.0]) cube([flange, sling_d, 9.0]);
        }
        translate([25.0, 8.0, 8.0]) cube([118.0, 62.0, 36.0]);
        translate([18.0, 28.0, 22.0]) cube([12.0, 22.0, 22.0]);
        translate([138.0, 28.0, 22.0]) cube([12.0, 22.0, 22.0]);
    }
}
mw40_power_brick_sling();
