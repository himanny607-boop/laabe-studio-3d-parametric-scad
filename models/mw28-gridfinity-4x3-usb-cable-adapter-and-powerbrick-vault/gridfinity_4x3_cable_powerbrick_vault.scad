// MW28: Gridfinity 4x3 USB-C Cable, Adapter & GaN PowerBrick Vault
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
grid_x = 4; grid_y = 3; pitch = 42.0;
vault_w = grid_x * pitch - 0.5;   // 167.5 mm
vault_d = grid_y * pitch - 0.5;   // 125.5 mm
vault_h = 52.0;
wall_t  = 4.5;

module gridfinity_4x3_vault() {
    difference() {
        cube([vault_w, vault_d, vault_h]);
        // GaN 140W brick bay
        translate([wall_t, wall_t, 10.0]) cube([59.5, vault_d - 2*wall_t, vault_h]);
        // 3 front adapter pockets
        for (i = [0:2])
            translate([69.0 + i*32.0, wall_t, 14.0]) cube([28.5, 33.5, vault_h]);
        // 4 rear coiled USB-C cable lanes
        for (j = [0:3])
            translate([69.0 + j*23.5, 42.5, 11.0]) cube([19.9, 78.5, vault_h]);
    }
}
gridfinity_4x3_vault();
