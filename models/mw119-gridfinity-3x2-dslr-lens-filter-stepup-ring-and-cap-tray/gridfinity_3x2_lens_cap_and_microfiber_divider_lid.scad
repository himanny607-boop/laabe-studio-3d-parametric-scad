// MW119 Part 3: Stacking Lens Cap & Microfiber Cloth Divider Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 18;
difference() {
  cube([W, D, H]);
  translate([36, 42, 8]) cylinder(h=12, r=26); // Snap-on 52-82mm lens cap well
  translate([70, 10, 7]) cube([48, 64, 13]);   // Folded optical microfiber bay
}