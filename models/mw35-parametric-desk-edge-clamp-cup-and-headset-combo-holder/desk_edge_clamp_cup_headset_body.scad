// MW35: Parametric Desk Edge Clamp Cup & Headset Combo Holder
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
body_w = 118.0; body_d = 146.0; cup_h = 56.0;
module mw35_desk_cup_headset_combo() {
    difference() {
        union() {
            cube([body_w, body_d, 14.0]);
            translate([18.0, 0.0, 0.0]) cube([82.0, 46.0, 48.0]);
            translate([6.0, 44.0, 0.0]) cube([106.0, 38.0, 42.0]);
            translate([59.0, 96.0, 0.0]) cylinder(h=cup_h, r=50.0, $fn=64);
        }
        translate([59.0, 96.0, 7.0]) cylinder(h=cup_h, r=41.0, $fn=64);
        translate([28.0, 10.0, 20.0]) cube([62.0, 24.0, 32.0]);
    }
}
mw35_desk_cup_headset_combo();
