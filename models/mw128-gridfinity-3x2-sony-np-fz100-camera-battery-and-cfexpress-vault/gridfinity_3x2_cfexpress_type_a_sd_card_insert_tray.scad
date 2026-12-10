// MW128 Part 2: CFexpress Type-A (x6), SD UHS-II (x4) & USB-C Reader Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 119.5; W = 77.5; H = 22.0;
difference() {
  cube([L, W, H]);
  for (i = [0 : 5]) translate([9.0 + i * 17.5, 10.0, 6.5]) cube([13.0, 23.0, 17.0]);
  for (j = [0 : 3]) translate([9.0 + j * 15.0, 42.0, 6.5]) cube([11.2, 26.0, 17.0]);
  translate([72.0, 41.0, 7.5]) cube([39.0, 27.5, 16.0]);
}
