// MW49 Part 3: Gridfinity 2x1 Fresh / Used Battery Status Sorting Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 18.0;
module mw49_status_tray() {
    difference() {
        cube([lx, ly, h]);
        translate([6.0, 6.0, 5.5]) cube([33.0, 30.0, 14.0]);
        translate([45.0, 6.0, 5.5]) cube([33.0, 30.0, 14.0]);
    }
}
mw49_status_tray();
