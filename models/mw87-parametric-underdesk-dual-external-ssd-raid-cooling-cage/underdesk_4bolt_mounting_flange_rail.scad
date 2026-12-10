// MW87 Part 2: Under-Desk 4-Bolt Countersunk Mounting Flange Rail
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
rail_w = 148.0; rail_d = 34.0; rail_h = 16.0;

module underdesk_mounting_rail() {
    difference() {
        union() {
            cube([rail_w, rail_d, 10.5]);
            translate([0, 10.0, 0]) cube([rail_w, 14.0, rail_h]);
        }
        for (bx = [18.0, 56.0, 92.0, 130.0])
            translate([bx, 17.0, 6.0]) cylinder(h=12.0, r=6.2, $fn=32);
    }
}
underdesk_mounting_rail();
