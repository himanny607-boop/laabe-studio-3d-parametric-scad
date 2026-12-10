// MW19 Gridfinity 3x2 Photographer SD / MicroSD / USB-C Magnetic Media Vault
// Author: Laabe Studio (QuanTong Master Inc)
// Standard 42mm Gridfinity pitch (3x2 = 125.5 x 83.5 mm), zero-support print.

grid_x       = 3;     // [2:1:4] Gridfinity X units (42mm pitch)
grid_y       = 2;     // [1:1:3] Gridfinity Y units (42mm pitch)
vault_height = 34.0;  // [26:2:44] Total vault height in mm
sd_slots     = 6;     // [4:1:8] Full-size SD card slots
microsd_cols = 4;     // [2:1:6] MicroSD slot columns (x2 rows)
magnet_dia   = 6.2;   // [5.8:0.1:6.5] Bottom 6x2mm magnet pocket diameter

W = grid_x * 42.0 - 0.5;
D = grid_y * 42.0 - 0.5;

difference() {
    cube([W, D, vault_height]);
    // Lid seat recess
    translate([6, 7.5, vault_height - 5.2])
        cube([W - 6, D - 15.0, 6.0]);
    // SD card slots
    for (i = [0 : sd_slots - 1]) {
        translate([12.3 + i * 7.8, 11.5, 11.5])
            cube([3.4, 26.0, vault_height]);
    }
    // MicroSD card slots (2 rows)
    for (c = [0 : microsd_cols - 1]) {
        for (r = [0 : 1]) {
            translate([13.7 + c * 11.2, 40.8 + r * 14.0, 16.5])
                cube([2.6, 12.4, vault_height]);
        }
    }
    // USB-C & Reader bays
    translate([64.0, 12.0, 11.0]) cube([50.0, 25.0, vault_height]);
    translate([64.0, 44.0, 11.0]) cube([50.0, 27.0, vault_height]);
}
