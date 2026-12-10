// MW79 Part 3: ND/CPL Filter Spacer & Step-Up Ring Lid Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
lid_w = 84.0; lid_d = 126.0; lid_h = 14.0;

module filter_lid_tray() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([42.0, 42.0, 5.5]) cylinder(h = lid_h, r = 34.0, $fn = 64);
        translate([8.0, 82.0, 5.5]) cube([68.0, 36.0, lid_h]);
    }
}
filter_lid_tray();
