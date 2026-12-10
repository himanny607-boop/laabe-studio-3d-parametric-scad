// MW115 Part 3: Gridfinity 2x2 Converter Drying Stand & Stacking Cap
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 16;
difference() {
  cube([W, D, H]);
  translate([8, 8, 11.5]) cube([68, 68, 5]);       // Stacking drip moat
  for (cx = [24, 42, 60]) translate([cx, 52, 5]) cylinder(h=12, r=6.2); // Converter wells
  translate([16, 18, 5.5]) cube([52, 12, 11]);     // Nib & feed drying cradle
}
