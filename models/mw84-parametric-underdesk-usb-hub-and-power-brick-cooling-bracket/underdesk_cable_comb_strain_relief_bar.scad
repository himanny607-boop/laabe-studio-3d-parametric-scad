// MW84 Part 3: Under-Desk 8-Slot Cable Comb Strain-Relief Bar
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
cw = 148.0; cd = 32.0; ch = 22.0;

module cable_comb_bar() {
    difference() {
        union() {
            cube([cw, cd, 11.0]);
            translate([16.0, 0.0, 0.0]) cube([116.0, cd, ch]);
        }
        for (k = [0:7]) {
            translate([22.0 + k*13.5, 4.0, 8.5]) cube([7.0, cd, ch]);
        }
        translate([8.0, 16.0, -1.0]) cylinder(h=14.0, r=2.3, $fn=24);
        translate([140.0, 16.0, -1.0]) cylinder(h=14.0, r=2.3, $fn=24);
    }
}
cable_comb_bar();
