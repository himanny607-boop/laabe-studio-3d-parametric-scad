// MW107 Part 2: Solder Sucker & Brass Wool Tip-Cleaner Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 24;
difference() {
  cube([W, D, H]);
  translate([36, 38, 7]) cylinder(h=19, r=25.0);              // Brass wool cup
  translate([68, 12, 9]) cube([42, 22, 17]);                  // Solder sucker cradle
  translate([68, 42, 9]) cube([42, 22, 17]);                  // Spare tips & rosin tray
}
