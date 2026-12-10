// MW70 Part 1 (70th Milestone Flagship): Gridfinity 4x2 Creator Command Main Chassis
// Laabe Studio (QuanTong Master Inc)
dock_w = 168.0; dock_d = 84.0; dock_h = 36.0;

module creator_command_chassis() {
    difference() {
        cube([dock_w, dock_d, dock_h]);
        translate([8, 8, 12]) cube([78, 68, 26]);   // Angled macro-pad / Stream Deck bay
        translate([94, 8, 10]) cube([66, 34, 28]);  // NVMe SSD enclosure dock
        translate([94, 48, 11]) cube([30, 28, 27]); // USB-C hub bay A
        translate([130, 48, 11]) cube([30, 28, 27]); // USB-C hub bay B
    }
}
creator_command_chassis();
