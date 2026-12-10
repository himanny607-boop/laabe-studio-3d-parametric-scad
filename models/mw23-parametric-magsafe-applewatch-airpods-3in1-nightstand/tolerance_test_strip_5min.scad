// MW23 5-Minute Cable & Puck Clearance Test Strip (3.2 / 3.5 / 3.8 mm cable channels)
difference() {
    cube([78, 26, 8]);
    translate([12.4, -1, 2.5]) cube([3.2, 28, 6]);
    translate([26.25, -1, 2.5]) cube([3.5, 28, 6]);
    translate([40.1, -1, 2.5]) cube([3.8, 28, 6]);
    translate([63, 13, 3.5]) cylinder(h = 6, d = 20.0, $fn = 32);
}
