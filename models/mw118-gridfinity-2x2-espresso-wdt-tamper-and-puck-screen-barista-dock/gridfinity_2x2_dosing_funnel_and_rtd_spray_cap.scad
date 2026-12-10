// MW118 Part 3: Gridfinity 2x2 Magnetic Dosing Funnel & RDT Spray Cap
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 18;
difference() {
  cube([W, D, H]);
  difference() {
    translate([33, 42, 7.5]) cylinder(h=12, r=26.0); // 58mm dosing ring groove
    translate([33, 42, 7.5]) cylinder(h=12, r=18.0); // Center alignment boss
  }
  translate([68, 42, 6.5]) cylinder(h=13, r=10.2);   // 10mL RDT spray bottle collar
}
