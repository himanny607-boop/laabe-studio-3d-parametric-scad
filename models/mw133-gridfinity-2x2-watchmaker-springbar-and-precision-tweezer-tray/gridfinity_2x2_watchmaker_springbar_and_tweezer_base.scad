// MW133 Part 1: Gridfinity 2x2 Watchmaker Spring-Bar & Precision Tweezer Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 83.5; W = 83.5; H = 36.0;
difference() {
  cube([L, W, H]);
  translate([8.0, 56.0, 18.0]) cube([67.5, 16.0, 20.0]); // Bergeon spring-bar tool groove
  translate([8.0, 36.0, 18.0]) cube([67.5, 14.0, 20.0]); // Dumont precision tweezer bay
  translate([25.0, 19.0, 17.0]) cylinder(h=21.0, r=13.5); // 10x watchmaker loupe well
  translate([44.0, 9.0, 19.0]) cube([31.5, 20.0, 19.0]); // Caseback opener & pushers tray
}
