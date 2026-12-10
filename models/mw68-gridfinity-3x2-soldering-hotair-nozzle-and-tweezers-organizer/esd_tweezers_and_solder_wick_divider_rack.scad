// MW68 Part 3: ESD Tweezers & Solder Wick Spool Divider Rack
// Laabe Studio (QuanTong Master Inc)
rack_w = 118.0; rack_d = 38.0; rack_h = 24.0;

module tweezers_rack() {
    difference() {
        cube([rack_w, rack_d, rack_h]);
        translate([8, 7, 9]) cube([66, 10, 17]);
        translate([8, 21, 9]) cube([66, 10, 17]);
        translate([96, 19, 6.5]) cylinder(h=20, r=13, $fn=48); // Wick spool pocket
    }
}
tweezers_rack();
