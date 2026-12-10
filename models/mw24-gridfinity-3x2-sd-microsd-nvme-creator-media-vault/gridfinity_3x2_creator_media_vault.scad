// MW24: Parametric Gridfinity 3x2 SD / MicroSD / USB-C / NVMe Creator Media Vault
// Author: Laabe Studio (QuanTong Master Inc) | 100% Support-Free

grid_x = 3;
grid_y = 2;
pitch = 42.0;
clearance = 0.5;
total_w = grid_x * pitch - clearance;  // 125.5 mm
total_d = grid_y * pitch - clearance;  // 83.5 mm
vault_h = 34.0;
lid_h = 12.0;
magnet_d = 6.2;
magnet_h = 2.6;

module media_vault_body() {
    difference() {
        cube([total_w, total_d, vault_h]);
        // 6x Full-Size SD Card Slots (25.2 x 3.2 x 16.5 mm)
        for (i = [0:5]) {
            translate([8.0 + i * 7.4, 52.0, vault_h - 16.5])
                cube([3.2, 25.2, 17.0]);
        }
        // 8x MicroSD Card Slots (13.0 x 2.2 x 11.0 mm)
        for (i = [0:7]) {
            translate([56.0 + i * 5.2, 62.0, vault_h - 11.0])
                cube([2.2, 13.0, 12.0]);
        }
        // 4x USB-C Dongle Bays (13.5 x 11.0 x 16.0 mm)
        for (i = [0:3]) {
            translate([56.0 + i * 16.5, 45.0, vault_h - 16.0])
                cube([13.5, 11.0, 17.0]);
        }
        // M.2 2280 NVMe SSD Bay + Adapter Bay
        translate([8.0, 10.0, vault_h - 13.0]) cube([84.0, 24.0, 14.0]);
        translate([98.0, 10.0, vault_h - 16.0]) cube([20.0, 24.0, 17.0]);
        // 4x Corner 6x2mm Magnet Recesses
        for (mx = [4.5, total_w - 4.5])
            for (my = [4.5, total_d - 4.5])
                translate([mx, my, vault_h - magnet_h])
                    cylinder(d = magnet_d, h = magnet_h + 0.5, $fn = 36);
    }
}

media_vault_body();
