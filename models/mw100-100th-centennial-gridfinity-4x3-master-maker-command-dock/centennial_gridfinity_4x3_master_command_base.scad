// MW100 Part 1: 100th Centennial Gridfinity 4x3 Master Maker Command Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 168; D = 126; H = 46;
difference() {
  cube([W, D, H]);
  translate([10, 10, 18]) cube([148, 30, 30]);     // Digital caliper bay
  translate([10, 48, 14]) cube([76, 68, 34]);      // Instrument / meter bay
  translate([112, 82, 16]) cylinder(h=32, r=13.5); // Precision driver collet
  translate([144, 82, 16]) cylinder(h=32, r=11.0); // Secondary tool collet
  translate([96, 48, 26]) cube([62, 16, 22]);      // Nozzle & fastener strip
  translate([96, 100, 26]) cube([62, 16, 22]);     // Probe & deburrer strip
}
