// MW90 Part 1 (90th Milestone Flagship): Modular Creator Desk Cable & Dock Command Rail Chassis
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 240; D = 86; H = 48;
difference() {
  union() {
    cube([W, 62, 30]);
    translate([0, 62, 0]) cube([W, 24, H]);
  }
  translate([14, 14, 16]) cube([212, 44, 18]);
  for (c = [0:5])
    translate([20 + c*37.5, 66, 22]) cube([12, 22, 28]);
  translate([24, 30, -0.1]) cube([192, 26, 4.6]);
}
