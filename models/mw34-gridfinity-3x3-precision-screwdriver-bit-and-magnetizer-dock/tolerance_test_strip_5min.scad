// MW34: 5-Min Bit Bore Calibration Strip (4.0 / 4.2 / 6.35 / 6.55mm)
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
difference() {
    cube([86.0, 24.0, 10.5]);
    translate([14.0, 12.0, 2.5]) cylinder(h=9.0, r=2.2, $fn=28);
    translate([32.0, 12.0, 2.5]) cylinder(h=9.0, r=2.4, $fn=28);
    translate([52.0, 12.0, 2.5]) cylinder(h=9.0, r=3.4, $fn=32);
    translate([72.0, 12.0, 2.5]) cylinder(h=9.0, r=3.6, $fn=32);
}
