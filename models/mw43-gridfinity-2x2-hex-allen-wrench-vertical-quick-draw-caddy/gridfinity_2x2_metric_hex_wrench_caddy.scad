// MW43 Part 1: Gridfinity 2x2 Metric Hex Allen Wrench Vertical Quick-Draw Caddy
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 84.0; d = 84.0;
module mw43_metric_caddy() {
    difference() {
        union() {
            cube([w, 30, 28]);
            translate([0, 28, 0]) cube([w, 28, 43]);
            translate([0, 54, 0]) cube([w, 30, 58]);
        }
        for (p=[[18,15,6.4,28],[42,15,7.6,28],[66,15,8.8,28],[18,42,9.6,43],[42,42,11.2,43],[66,42,12.8,43],[27,69,15.2,58],[57,69,18.4,58]])
            translate([p[0], p[1], 10]) cylinder(d=p[2], h=p[3], $fn=32);
    }
}
mw43_metric_caddy();
