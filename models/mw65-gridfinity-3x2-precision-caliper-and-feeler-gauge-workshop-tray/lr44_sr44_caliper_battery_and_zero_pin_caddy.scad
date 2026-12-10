// MW65 Part 3: LR44/SR44 Caliper Battery & Zero-Pin Caddy
// Laabe Studio (QuanTong Master Inc)
w = 62.0; d = 38.0; h = 20.0;
cell_r = 6.6; // LR44/SR44 clearance radius

module battery_caddy() {
    difference() {
        cube([w, d, h]);
        for (cx = [14, 31, 48]) {
            translate([cx, 13, h - 10.5]) cylinder(h=12, r=cell_r, $fn=40);
        }
        translate([8, 24, h - 11]) cube([46, 9, 13]);
    }
}
battery_caddy();
