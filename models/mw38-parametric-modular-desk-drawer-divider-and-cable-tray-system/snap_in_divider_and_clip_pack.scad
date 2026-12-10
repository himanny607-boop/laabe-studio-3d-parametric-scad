// MW38: Snap-In Divider Rail & 4-Diameter Cable Retention Pack
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
difference() {
    cube([116.0, 36.0, 16.0]);
    translate([6.0, 22.0, 5.0]) cube([104.0, 9.0, 12.0]);
    for (i = [0:3])
        translate([15.6 + i*26.0, 4.0, 4.5]) cube([4.8 + i*1.0, 14.0, 13.0]);
}
