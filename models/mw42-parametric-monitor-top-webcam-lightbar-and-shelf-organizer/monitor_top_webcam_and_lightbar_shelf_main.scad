// MW42 Part 1: Parametric Monitor-Top Webcam & Lightbar Shelf
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 240.0; d = 105.0; h = 42.0; lip_d = 16.0;
module mw42_monitor_shelf() {
    difference() {
        union() {
            cube([w, lip_d, 38.0]);
            translate([0, lip_d, 18.0]) cube([w, d-lip_d, 20.0]);
            translate([86, 44, 33.0]) cube([68, 48, 9.0]);
        }
        translate([66, 8, 28.0]) cube([108, 22, 12.0]);
        translate([12, 22, 26.5]) cube([62, 70, 14.0]);
        translate([166, 22, 26.5]) cube([62, 70, 14.0]);
    }
}
mw42_monitor_shelf();
