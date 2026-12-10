// MW55 Part 2: Gridfinity 2x1 Balanced 4.4mm Cable Spool Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 28.0;
module mw55_balanced_cable_spool() {
    difference() {
        cube([lx, ly, h]);
        translate([42.0, 21.0, 9.5]) scale([34.0/15.0, 1.0, 1.0]) cylinder(r=14.4, h=20.0, $fn=48);
        translate([74.0, 16.0, 16.0]) cube([12.0, 10.0, 14.0]);
    }
    translate([42.0, 21.0, 9.5]) scale([34.0/15.0, 1.0, 1.0]) cylinder(r=5.7, h=15.5, $fn=36);
}
mw55_balanced_cable_spool();
