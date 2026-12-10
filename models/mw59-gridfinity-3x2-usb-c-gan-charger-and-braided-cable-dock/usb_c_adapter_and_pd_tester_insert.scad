// MW59 Part 3: USB-C Inline PD Tester & Adapter Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 116.0; ly = 36.0; h = 18.0;
module mw59_pd_adapter_insert() {
    difference() {
        cube([lx, ly, h]);
        translate([6.0, 6.0, 6.0]) cube([50.0, 24.0, 14.0]);
        translate([62.0, 6.0, 7.0]) cube([24.0, 24.0, 13.0]);
        translate([91.0, 6.0, 7.0]) cube([19.0, 24.0, 13.0]);
    }
}
mw59_pd_adapter_insert();
