// MW95 Part 2: Switch Stem Holder & Spring Oil Tray Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 118; D = 76; H = 14;
difference() {
  cube([W, D, H]);
  for (ix = [0:5], iy = [0:1])
    translate([11 + ix*17, 42.5 + iy*14, 4.5]) cube([10.5, 9, 11]);
  translate([8, 8, 5]) cube([50, 25, 11]);
  translate([64, 12, 6]) cube([46, 17, 10]);
}
