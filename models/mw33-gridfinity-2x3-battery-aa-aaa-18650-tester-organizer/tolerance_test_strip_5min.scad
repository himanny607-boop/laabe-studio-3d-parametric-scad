// MW33 5-Minute AA / AAA / 18650 Clearance Strip
difference() {
    cube([84.0, 24.0, 10.5]);
    translate([14.0, 12.0, 2.8]) cylinder(h=9.0, r=5.5, $fn=32);
    translate([36.0, 12.0, 2.8]) cylinder(h=9.0, r=7.5, $fn=36);
    translate([62.0, 12.0, 2.8]) cylinder(h=9.0, r=9.5, $fn=40);
}
