// MW37: 5-Minute Ruler & Caliper Slot Calibration Strip
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
difference() {
    cube([84.0, 24.0, 10.0]);
    for (i = [0:3])
        translate([8.0 + i*18.0, 12.0 - (4.0 + i*0.4)/2, 3.5]) cube([14.0, 4.0 + i*0.4, 8.0]);
}
