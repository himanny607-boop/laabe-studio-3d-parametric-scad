// MW33: Gridfinity 2x3 Battery (AA / AAA / 18650) & Tester Organizer
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
box_w = 83.5; box_d = 125.5; box_h = 46.0;
module mw33_battery_organizer() {
    difference() {
        cube([box_w, box_d, box_h]);
        for (i=[0:3], j=[0:1]) translate([14.0+i*18.5, 108.0-j*18.5, 12.0]) cylinder(h=36.0, r=7.5, $fn=36);
        for (i=[0:3], j=[0:1]) translate([13.5+i*14.0, 72.0-j*14.0, 16.0]) cylinder(h=32.0, r=5.5, $fn=32);
        for (i=[0:2]) translate([16.5+i*22.0, 40.0, 10.0]) cylinder(h=38.0, r=9.5, $fn=40);
        translate([7.0, 6.0, 14.0]) cube([69.5, 18.5, 34.0]);
    }
}
mw33_battery_organizer();
