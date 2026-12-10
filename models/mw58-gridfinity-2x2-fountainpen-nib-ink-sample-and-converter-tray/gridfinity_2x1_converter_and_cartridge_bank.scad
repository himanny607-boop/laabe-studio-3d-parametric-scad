// MW58 Part 2: Gridfinity 2x1 Converter (3x) & Ink Cartridge (6x) Bank
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 26.0;
module mw58_converter_cartridge_bank() {
    difference() {
        cube([lx, ly, h]);
        for (cy = [10.0, 21.0, 32.0]) {
            translate([7.0, cy - 4.0, 13.0]) cube([45.0, 8.0, 15.0]);
        }
        for (col = [61.5, 73.5]) {
            for (row = [10.5, 21.0, 31.5]) {
                translate([col, row, 8.0]) cylinder(r=4.2, h=20.0, $fn=28);
            }
        }
    }
}
mw58_converter_cartridge_bank();
