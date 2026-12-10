// MW60 Part 1 (60th Milestone!): Mechanical Keyboard Switch Lube Station Main Deck
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 168.0; ly = 112.0; h = 26.0; socket = 13.2;
module mw60_switch_lube_deck() {
    difference() {
        cube([lx, ly, h]);
        for (r = [0:3]) for (c = [0:6]) {
            translate([14.0 + c*17.5 - socket/2, 16.0 + r*22.0 - socket/2, 11.0])
                cube([socket, socket, 17.0]);
        }
        translate([148.0, 30.0, 8.0]) cylinder(r=14.2, h=20.0, $fn=48);
        translate([140.0, 54.0, 15.0]) cube([16.0, 50.0, 13.0]);
    }
}
mw60_switch_lube_deck();
