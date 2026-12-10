// MW109 Part 2: USB-C Travel Cable Spool & MicroSD Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 76; D = 76; H = 20;
difference() {
  cube([W, D, H]);
  difference() {
    translate([38, 42, 7]) cylinder(h=15, r=28.0);            // Outer cable coil channel
    translate([38, 42, 6]) cylinder(h=17, r=12.0);            // Inner winding hub
  }
  translate([14, 6, 9]) cube([48, 10, 13]);                   // SD / MicroSD card bay
}
