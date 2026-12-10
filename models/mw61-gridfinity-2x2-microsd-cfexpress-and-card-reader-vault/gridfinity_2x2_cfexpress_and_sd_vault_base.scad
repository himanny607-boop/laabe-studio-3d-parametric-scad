// MW61 Part 1: Gridfinity 2x2 CFexpress Type B, SD & MicroSD Vault Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 34.0;
module mw61_card_vault_base() {
    difference() {
        cube([lx, ly, h]);
        for (i = [0:3]) translate([9.0 + i*17.5, 56.0, 10.0]) cube([13.5, 20.0, 26.0]);
        for (i = [0:5]) translate([8.0 + i*11.8, 31.0, 14.0]) cube([8.6, 17.0, 22.0]);
        for (i = [0:7]) translate([8.0 + i*8.8, 10.0, 19.0]) cube([6.0, 13.0, 17.0]);
    }
}
mw61_card_vault_base();
