// MW37: Caliper Jaw Guard & CR2032/LR44 Battery Caddy (Gridfinity 2x1)
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 83.5; d = 41.5; h = 22.0;
difference() {
    cube([w, d, h]);
    translate([8.0, 8.0, 9.0]) cube([34.0, 25.0, 14.0]);
    translate([58.0, 14.0, 7.0]) cylinder(h=16.0, r=10.8, $fn=40);
    translate([58.0, 29.0, 8.0]) cylinder(h=15.0, r=7.2, $fn=32);
    translate([72.0, 6.0, 8.0]) cube([6.0, 29.0, 15.0]);
}
