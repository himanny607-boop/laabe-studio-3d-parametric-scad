// MW86 Part 2: Raspberry Pi 5 Active Cooler Heatsink Airflow Shroud Frame
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
shroud_w = 114.0; shroud_d = 72.0; shroud_h = 18.0;

module rpi5_airflow_shroud() {
    difference() {
        cube([shroud_w, shroud_d, shroud_h]);
        translate([6.0, 6.0, 9.0]) cube([102.0, 60.0, shroud_h]);
        // GPIO 40-pin ribbon access trench
        translate([12.0, 54.0, 6.5]) cube([86.0, 11.0, shroud_h]);
    }
    for (rx = [14.0:20.0:78.0])
        translate([rx, 12.0, 9.0]) cube([9.5, 48.0, 7.5]);
}
rpi5_airflow_shroud();
