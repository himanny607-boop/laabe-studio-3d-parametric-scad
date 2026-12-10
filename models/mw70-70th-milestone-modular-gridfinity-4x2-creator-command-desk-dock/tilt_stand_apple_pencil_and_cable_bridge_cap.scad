// MW70 Part 3 (70th Milestone Flagship): Tilt Stand, Stylus & Cable Bridge Cap
// Laabe Studio (QuanTong Master Inc)
cap_w = 160.0; cap_d = 42.0; cap_h = 22.0;

module tilt_cable_bridge() {
    difference() {
        cube([cap_w, cap_d, cap_h]);
        translate([10, 7, 8.5]) cube([140, 12, 16]);  // Tablet/phone tilt cradle
        translate([10, 24, 11]) cube([96, 10, 13]);   // Stylus / precision driver bay
        for (k = [0:2])
            translate([114 + k*13, 23, 7]) cube([8, 13, 17]); // 3x cable pass-throughs
    }
}
tilt_cable_bridge();
