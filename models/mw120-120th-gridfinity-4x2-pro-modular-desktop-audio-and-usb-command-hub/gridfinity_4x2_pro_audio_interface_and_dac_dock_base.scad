// MW120 Part 1 (120th Milestone): Gridfinity 4x2 Pro Audio Interface & DAC Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 168; D = 84; H = 52;
difference() {
  cube([W, D, H]);
  translate([10, 10, 20]) cube([104, 64, 34]); // Desktop DAC / mini audio interface bay
  translate([142, 28, 26]) cylinder(h=28, r=16); // Rotary volume controller well
  translate([142, 58, 28]) cylinder(h=26, r=14); // 6.35mm TRS / XLR adapter cup
}