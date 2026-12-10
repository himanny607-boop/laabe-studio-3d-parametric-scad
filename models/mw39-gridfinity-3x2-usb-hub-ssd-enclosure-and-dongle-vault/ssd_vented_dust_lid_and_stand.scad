// MW39 Part 3: Stackable Vented Dust Cover & Desk Stand Lid
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lid_w = 125.5; lid_d = 83.5; lid_h = 14.0;

module mw39_vented_lid() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([6.0, 6.0, 9.5]) cube([lid_w - 12.0, lid_d - 12.0, 6.0]);
        for (i = [0:5]) translate([14.0 + i*17.0, 14.0, 6.5]) cube([10.0, 38.0, 8.0]);
        translate([10.0, 58.0, 6.5]) cube([105.5, 15.0, 8.0]);
    }
}
mw39_vented_lid();
