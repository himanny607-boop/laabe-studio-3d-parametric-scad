// MW108 Part 2: 90-Degree USB-C PD Charging Cable Dock Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 128; D = 84; H = 22;
difference() {
  cube([W, D, H]);
  translate([12, 32, 9]) cube([104, 20, 15]);                 // 90-deg USB-C cable raceway
  translate([28, 42, 8]) cylinder(h=16, r=12.0);              // Entry strain relief well
  translate([100, 42, 8]) cylinder(h=16, r=12.0);             // Exit strain relief well
  translate([44, 10, 12]) cube([40, 16, 12]);                 // MicroSD spare card bay
}
