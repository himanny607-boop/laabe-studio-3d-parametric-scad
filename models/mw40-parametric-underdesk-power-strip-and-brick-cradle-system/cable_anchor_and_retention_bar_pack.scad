// MW40 Part 3: 5-Channel AC/DC Power Cord Anchor & Retention Bar
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
bar_w = 140.0; bar_d = 40.0; bar_h = 20.0;

module mw40_cable_anchor_bar() {
    difference() {
        cube([bar_w, bar_d, bar_h]);
        for (i = [0:4]) translate([18.0 + i*22.0, -1.0, 7.5]) cube([12.0, bar_d + 2.0, 14.0]);
    }
}
mw40_cable_anchor_bar();
