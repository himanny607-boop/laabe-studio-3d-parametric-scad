// MW61 Part 3: MicroSD-to-SD Adapter & Eject Pin Drop-In Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 76.0; ly = 36.0; h = 16.0;
module mw61_adapter_insert() {
    difference() {
        cube([lx, ly, h]);
        translate([6.0, 6.0, 6.0]) cube([28.0, 24.0, 12.0]);
        translate([39.0, 6.0, 6.0]) cube([28.0, 24.0, 12.0]);
        translate([69.5, 6.0, 8.0]) cube([4.0, 24.0, 10.0]);
    }
}
mw61_adapter_insert();
