// MW30: Gridfinity 2x2 Precision Calipers & 3D Printer Nozzle Maintenance Kit
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm (Milestone Set #30)
box_w = 83.5; box_d = 83.5; box_h = 42.0;
nozzle_r = 5.2;

module gridfinity_2x2_nozzle_box() {
    difference() {
        cube([box_w, box_d, box_h]);
        // 6x M6 / Bambu hotend nozzle sockets
        for (cx = [17.5, 41.75, 66.0], cy = [53.0, 69.5])
            translate([cx, cy, 21.0]) cylinder(h=25.0, r=nozzle_r, $fn=36);
        // Caliper jaw rest & hex key bay
        translate([4.0, 4.0, 13.0]) cube([44.0, 35.0, 32.0]);
        // Needle & silicone sock bay
        translate([51.5, 4.0, 14.0]) cube([28.0, 35.0, 32.0]);
    }
}
gridfinity_2x2_nozzle_box();
