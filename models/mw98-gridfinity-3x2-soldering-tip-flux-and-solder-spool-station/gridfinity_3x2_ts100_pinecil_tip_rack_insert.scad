// MW98 Part 2: 8-Slot TS100 / Pinecil / T12 Tip & Tweezer Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 116; D = 74; H = 26;
difference() {
  cube([W, D, H]);
  for (i = [0:7]) translate([16 + i*12, 54, 8]) cylinder(h=20, r=3.6);
  translate([10, 10, 12]) cube([96, 24, 16]);
}
