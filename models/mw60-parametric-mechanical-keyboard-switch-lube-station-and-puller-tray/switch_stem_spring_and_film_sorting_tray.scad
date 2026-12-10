// MW60 Part 2: 4-Compartment Stem, Spring, Top Housing & Switch Film Sorting Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 168.0; ly = 64.0; h = 20.0;
module mw60_sorting_tray() {
    difference() {
        cube([lx, ly, h]);
        for (x0 = [6.0, 47.0, 88.0, 129.0]) {
            w_bay = (x0 == 129.0) ? 33.0 : 36.0;
            translate([x0, 7.0, 6.0]) cube([w_bay, 50.0, 16.0]);
        }
    }
}
mw60_sorting_tray();
