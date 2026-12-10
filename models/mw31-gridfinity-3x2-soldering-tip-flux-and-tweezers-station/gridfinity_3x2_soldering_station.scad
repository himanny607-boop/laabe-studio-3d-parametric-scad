// MW31: Gridfinity 3x2 Soldering Tip, Flux & Tweezers Station
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
box_w = 125.5; box_d = 83.5; box_h = 44.0;
tip_r = 4.6; flux_r = 15.5;

module mw31_soldering_station() {
    difference() {
        cube([box_w, box_d, box_h]);
        for (k = [0:5])
            translate([18.0 + k*14.5, 66.0, 12.0]) cylinder(h=34.0, r=tip_r, $fn=36);
        translate([105.0, 31.0, 14.0]) cylinder(h=32.0, r=flux_r, $fn=48);
        translate([6.0, 6.5, 16.0]) cube([76.0, 18.0, 30.0]);
        translate([6.0, 29.0, 13.0]) cube([76.0, 23.0, 33.0]);
    }
}
mw31_soldering_station();
