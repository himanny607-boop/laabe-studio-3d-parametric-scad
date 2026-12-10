// MW34: Gridfinity 3x3 Precision Screwdriver, Bit & Magnetizer Dock
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
box_w = 125.5; box_d = 125.5; box_h = 42.0;
module mw34_screwdriver_dock() {
    difference() {
        cube([box_w, box_d, box_h]);
        // 2x Precision driver handle wells
        translate([22.0, 102.0, 10.0]) cylinder(h=34.0, r=11.2, $fn=40);
        translate([50.0, 102.0, 10.0]) cylinder(h=34.0, r=11.2, $fn=40);
        // Magnetizer / demagnetizer block recess
        translate([70.0, 86.0, 14.0]) cube([48.0, 31.0, 30.0]);
        // 12x 1/4-inch (6.35mm) + 12x 4mm micro hex bit array
        for (ci=[0:5], rj=[0:3]) {
            translate([16.0 + ci*18.6, 20.0 + rj*16.2, rj < 2 ? 22.0 : 25.0])
                cylinder(h=22.0, r=(rj < 2 ? 4.6 : 3.4), $fn=24);
        }
    }
}
mw34_screwdriver_dock();
