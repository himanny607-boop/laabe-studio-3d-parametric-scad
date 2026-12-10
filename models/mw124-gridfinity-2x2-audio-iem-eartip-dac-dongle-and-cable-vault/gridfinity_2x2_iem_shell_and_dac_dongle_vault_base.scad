// MW124 Part 1: Gridfinity 2x2 Audio IEM Shell & USB-C DAC Dongle Vault Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 83.5; W = 83.5; H = 34.0;
difference() {
  cube([L, W, H]);
  translate([24.0, 56.0, 12]) cylinder(h=24, r=16.5); // Left IEM monitor shell cradle
  translate([59.5, 56.0, 12]) cylinder(h=24, r=16.5); // Right IEM monitor shell cradle
  translate([8.0, 10.0, 11]) cube([67.5, 22.0, 25]); // USB-C DAC dongle bay (KA13/Dawn Pro/5K)
  translate([36.0, 30.0, 16]) cube([11.5, 14.0, 20]); // 4.4mm Pentaconn plug relief channel
}
