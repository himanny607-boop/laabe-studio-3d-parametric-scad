// MW56 Part 3: ActionCam Thumbscrew & Quick-Mount Tray Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 78.0; ly = 38.0; h = 18.0;
module mw56_thumbscrew_mount_tray() {
    difference() {
        cube([lx, ly, h]);
        translate([7.0, 7.0, 6.5]) cube([37.0, 10.5, 13.5]);
        translate([7.0, 21.5, 6.5]) cube([37.0, 10.0, 13.5]);
        translate([49.0, 7.0, 5.5]) cube([22.0, 24.0, 14.5]);
    }
}
mw56_thumbscrew_mount_tray();
