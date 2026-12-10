// MW60 Part 3: Switch Opener, Wire Keycap Puller & Tweezers Dock
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 112.0; ly = 48.0; h = 22.0;
module mw60_puller_dock() {
    difference() {
        cube([lx, ly, h]);
        translate([22.0, 24.0, 7.0]) cylinder(r=14.0, h=17.0, $fn=48);
        translate([42.0, 7.0, 10.0]) cube([64.0, 11.0, 14.0]);
        translate([42.0, 21.0, 10.0]) cube([64.0, 10.0, 14.0]);
        translate([42.0, 34.0, 12.0]) cube([64.0, 8.0, 12.0]);
    }
}
mw60_puller_dock();
