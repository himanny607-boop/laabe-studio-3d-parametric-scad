// MW25 5-Minute Tolerance Test Strip (USB-C / Thunderbolt / AC Cable & Screw Gauge)
difference() {
    cube([72.0, 28.0, 12.0]);
    translate([6.0, 5.0, 5.0])  cube([5.5, 18.0, 8.0]);   // 5.5mm USB-C
    translate([18.0, 5.0, 4.5]) cube([6.5, 18.0, 8.0]);   // 6.5mm Thunderbolt
    translate([31.0, 5.0, 4.0]) cube([8.0, 18.0, 8.5]);   // 8.0mm AC Cord
    translate([46.0, 6.0, 7.5]) cube([12.0, 16.0, 5.0]);  // VHB Tape Recess
    translate([64.5, 14.0, 8.0]) cylinder(d = 8.0, h = 4.5, $fn = 36);
}
