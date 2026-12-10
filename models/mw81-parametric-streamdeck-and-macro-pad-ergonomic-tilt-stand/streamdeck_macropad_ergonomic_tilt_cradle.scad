// MW81 Part 1: Parametric StreamDeck & Macro Pad Ergonomic 28-Deg Tilt Cradle
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
deck_w = 132.0; deck_d = 96.0; tilt_deg = 28.0; front_h = 16.0;

module streamdeck_ergonomic_cradle() {
    difference() {
        polyhedron(
            points=[[0,0,0],[deck_w,0,0],[deck_w,deck_d,0],[0,deck_d,0],
                    [0,0,front_h+4],[deck_w,0,front_h+4],[deck_w,deck_d,58],[0,deck_d,58]],
            faces=[[0,1,2,3],[4,7,6,5],[0,4,5,1],[1,5,6,2],[2,6,7,3],[3,7,4,0]]
        );
        translate([8.0, 8.0, 12.0]) rotate([tilt_deg, 0, 0]) cube([116.0, 82.0, 40.0]);
        translate([52.0, 68.0, 6.0]) cube([28.0, 32.0, 30.0]);
    }
}
streamdeck_ergonomic_cradle();
