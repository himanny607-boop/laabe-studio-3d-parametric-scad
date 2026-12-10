// MW55 Part 3: IEM Eartips & Cleaning Brush Organizer Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 76.0; ly = 36.0; h = 18.0;
module mw55_eartips_insert() {
    difference() {
        cube([lx, ly, h]);
        for (ex = [14.0, 32.0, 50.0]) for (ey = [11.0, 25.0])
            translate([ex, ey, 7.0]) cylinder(r=5.8, h=13.0, $fn=32);
        translate([60.0, 6.0, 7.5]) cube([10.0, 24.0, 12.0]);
    }
    for (ex = [14.0, 32.0, 50.0]) for (ey = [11.0, 25.0])
        translate([ex, ey, 7.0]) cylinder(r=2.2, h=7.5, $fn=24);
}
mw55_eartips_insert();
