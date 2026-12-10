// MW69 Part 2: Articulated KeyLight & 1/4-20 Webcam Riser Mount
// Laabe Studio (QuanTong Master Inc)
riser_w = 92.0; riser_d = 72.0; riser_h = 28.0;

module keylight_riser() {
    difference() {
        cube([riser_w, riser_d, riser_h]);
        translate([46, 36, 10]) cylinder(h=20, r=14, $fn=48); // 1/4-20 hex capture well
        translate([12, 12, 16]) cube([14, 48, 14]); // Left cable routing slot
        translate([66, 12, 16]) cube([14, 48, 14]); // Right cable routing slot
    }
}
keylight_riser();
