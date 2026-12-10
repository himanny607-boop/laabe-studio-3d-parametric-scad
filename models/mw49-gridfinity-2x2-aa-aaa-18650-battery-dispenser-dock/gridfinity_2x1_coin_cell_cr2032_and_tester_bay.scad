// MW49 Part 2: Gridfinity 2x1 6-Slot CR2032 Coin Cell & Digital Tester Bay
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 22.0;
module mw49_coin_tester_bay() {
    difference() {
        cube([lx, ly, h]);
        for (i = [0:5]) translate([8.0 + i*6.2, 9.0, 6.0]) cube([3.8, 24.0, 18.0]);
        translate([50.0, 7.0, 7.0]) cube([27.0, 28.0, 17.0]);
    }
}
mw49_coin_tester_bay();
