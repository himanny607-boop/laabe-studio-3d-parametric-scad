// MW72 Part 2: Under-Desk Heavy-Duty Mounting Rail Bracket
// Laabe Studio (QuanTong Master Inc)
rail_w = 180.0; rail_d = 44.0; rail_h = 22.0;

module underdesk_mounting_rail() {
    difference() {
        cube([rail_w, rail_d, rail_h]);
        translate([10, 8, 13]) cube([160, 28, 11]);
        for (sx = [26, 90, 154]) {
            translate([sx, 22, 8]) cylinder(h=16, r=6.5, $fn=32);
        }
    }
}
underdesk_mounting_rail();
