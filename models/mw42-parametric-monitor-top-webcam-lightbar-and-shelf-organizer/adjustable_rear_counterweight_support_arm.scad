// MW42 Part 2: Adjustable Rear Monitor Counterweight Support Arm
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 120.0; d = 72.0; h = 36.0;
module mw42_rear_support() {
    difference() {
        cube([w, d, h]);
        translate([22, 14, 24]) cube([76, 42, 14]);
        translate([6, 22, 24]) cube([12, 28, 14]);
        translate([102, 22, 24]) cube([12, 28, 14]);
    }
}
mw42_rear_support();
