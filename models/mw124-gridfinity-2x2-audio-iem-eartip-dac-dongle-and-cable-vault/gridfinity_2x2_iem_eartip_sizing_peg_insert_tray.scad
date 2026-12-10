// MW124 Part 2: 6-Peg S/M/L EarTip Sizing Tray & Braided Cable Winding Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
L = 77.5; W = 77.5; H = 18.0;
union() {
  difference() {
    cube([L, W, H]);
    translate([5.5, 5.5, 6.5]) cube([L-11, W-11, H]); // Inner insert cavity
  }
  for (px = [21.0, 38.75, 56.5], py = [22.0, 55.5])
    translate([px, py, 6.5]) cylinder(h=9.5, r1=3.2, r2=2.6); // 6x S/M/L eartip nozzle posts
}
