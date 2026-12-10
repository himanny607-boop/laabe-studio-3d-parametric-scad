// MW50 Part 3: Gridfinity 2x1 SD, Nozzle & M3 Fastener Vault
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 26.0;
module mw50_nozzle_vault() {
    difference() {
        cube([lx, ly, h]);
        for (r = [0:1], c = [0:1]) {
            translate([14.0 + c*14.0, 13.0 + r*16.0, 8.0]) cylinder(r=4.4, h=20, $fn=32);
        }
        for (c = [0:2]) {
            translate([38.0 + c*7.0, 7.0, 9.0]) cube([3.2, 28.0, 19.0]);
        }
        translate([61.0, 6.0, 7.5]) cube([17.0, 30.0, 20.0]);
    }
}
mw50_nozzle_vault();
