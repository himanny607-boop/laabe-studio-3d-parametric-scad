// MW58 Part 3: Fountain Pen Nib Tuning, Loupe & Brass Shim Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 76.0; ly = 36.0; h = 16.0;
module mw58_nib_tuning_insert() {
    difference() {
        cube([lx, ly, h]);
        translate([6.0, 6.0, 6.5]) cube([32.0, 24.0, 11.5]);
        translate([50.0, 18.0, 6.0]) cylinder(r=9.5, h=12.0, $fn=36);
        for (cy = [9.0, 18.0, 27.0]) {
            translate([66.5, cy, 5.5]) cylinder(r=3.6, h=12.5, $fn=24);
        }
    }
}
mw58_nib_tuning_insert();
