// MW110 Part 3: 3x2 ESD Magnetic Parts Catch Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([8, 8, 7.5]) cube([72, 68, 8]);     // Main magnetic screw catch dish
  translate([86, 8, 7.5]) cube([32, 31, 8]);    // SMD capacitor catch bay
  translate([86, 45, 7.5]) cube([32, 31, 8]);   // SMD resistor catch bay
}
