// MW37: Gridfinity 4x2 Calipers, Steel Ruler & Marking Gauge Station
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
box_w = 167.5; box_d = 83.5; box_h = 36.0;
clearance = 0.25;

module mw37_station_base() {
    difference() {
        cube([box_w, box_d, box_h]);
        // Digital caliper main beam + display head + jaw relief bay
        translate([10.0, 12.0, 16.0]) cube([148.0, 18.0 + clearance, 21.0]);
        translate([34.0, 8.0, 14.0]) cube([52.0, 36.0 + clearance, 23.0]);
        translate([10.0, 8.0, 12.0]) cube([24.0, 46.0 + clearance, 25.0]);
        // Dual steel ruler vertical slots (150mm & 300mm)
        translate([12.0, 60.0, 10.0]) cube([144.0, 4.5 + clearance, 27.0]);
        translate([12.0, 70.0, 10.0]) cube([144.0, 5.0 + clearance, 27.0]);
        // Wheel marking gauge cradle + 2x scribe wells
        translate([122.0, 42.0, 13.0]) cylinder(h=24.0, r=14.0 + clearance, $fn=48);
        translate([148.0, 38.0, 11.0]) cylinder(h=26.0, r=5.5 + clearance, $fn=32);
        translate([148.0, 50.0, 11.0]) cylinder(h=26.0, r=5.5 + clearance, $fn=32);
    }
}
mw37_station_base();
