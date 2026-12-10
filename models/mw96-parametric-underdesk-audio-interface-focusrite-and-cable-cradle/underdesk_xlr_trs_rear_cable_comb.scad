// MW96 Part 2: Under-Desk 6-Channel XLR / TRS Rear Cable Comb
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 148; D = 44; H = 26;
difference() {
  union() {
    translate([12, 0, 0]) cube([W - 24, D, H]);
    cube([W, D, 9]);
  }
  for (i = [0:5])
    translate([19 + i*20, 8, 9]) cube([10, 38, 20]);
  for (mx = [6, W-6])
    translate([mx, 22, 3.5]) cylinder(h=7, r=3.5);
}
