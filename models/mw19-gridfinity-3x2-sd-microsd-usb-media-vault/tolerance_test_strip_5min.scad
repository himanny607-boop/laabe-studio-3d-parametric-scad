// MW19 5-Minute Media Slot & Dust-Lid Rail Tolerance Test Strip
difference() {
    cube([66, 24, 7]);
    translate([8, 8, 2.6])   cube([26.0, 3.4, 5]);  // SD card slot gauge
    translate([8, 15, 3.0])  cube([13.5, 2.2, 5]);  // MicroSD slot gauge
    translate([42, 6, 3.2])  cube([16.0, 12.0, 5]); // Dust lid rail gauge
}
