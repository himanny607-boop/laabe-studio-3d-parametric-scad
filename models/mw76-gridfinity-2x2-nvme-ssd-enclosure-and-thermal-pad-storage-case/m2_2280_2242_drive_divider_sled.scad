// MW76 Part 2: M.2 2280 / 2242 Anti-Shock Drive Divider Sled
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
sled_w = 74.0; sled_d = 48.0; sled_h = 20.0;

module m2_divider_sled() {
    difference() {
        cube([sled_w, sled_d, sled_h]);
        for (k = [0:3]) {
            translate([6, 6 + k*10, sled_h - 13.5]) cube([62, 6.2, 14.5]);
        }
        translate([37, 24, sled_h - 6]) cylinder(r=11, h=7, $fn=36);
    }
}
m2_divider_sled();
