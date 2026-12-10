// MW57 Part 2: Magnetic Watch Puck Charger Dock Arm
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 72.0; ly = 52.0; h = 24.0;
module mw57_watch_charger_dock() {
    difference() {
        cube([lx, ly, h]);
        translate([36.0, 28.0, 12.0]) cylinder(r=14.2, h=14.0, $fn=48);
        translate([32.5, 38.0, 13.0]) cube([7.0, 15.0, 13.0]);
        translate([22.0, 4.0, 18.5]) cube([28.0, 8.0, 7.0]);
    }
}
mw57_watch_charger_dock();
