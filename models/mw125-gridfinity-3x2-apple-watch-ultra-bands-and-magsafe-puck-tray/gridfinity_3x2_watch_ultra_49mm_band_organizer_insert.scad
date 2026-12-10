// MW125 Part 2: Removable 4-Slot Apple Watch Ultra 49mm Band Organizer Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 119.5; W = 77.5; H = 18.0;
difference() {
  cube([L, W, H]);
  for (x0 = [6.0, 33.0, 60.0, 87.0]) {
    translate([x0, 6.0, 5.5]) cube([23.0, 57.0, 15.0]); // 49mm strap slot
  }
  translate([6.0, 66.5, 7.0]) cube([107.5, 6.5, 13.0]); // Spring-bar tool & lug pin groove
}
