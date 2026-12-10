// MW107 Part 3: 3x2 Activated Carbon Fume Filter Protective Grille Cover
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([8, 8, 9]) cube([110, 68, 6]);                    // Recessed airflow plenum
  for (k = [0:6]) translate([14 + k*14, 16, 4.5]) cube([8, 52, 10]); // Louvered intake ribs
}
