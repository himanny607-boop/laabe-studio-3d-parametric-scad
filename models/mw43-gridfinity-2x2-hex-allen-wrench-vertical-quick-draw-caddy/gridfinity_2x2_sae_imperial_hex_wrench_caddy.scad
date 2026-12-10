// MW43 Part 2: Gridfinity 2x2 SAE Imperial Hex Allen Wrench Quick-Draw Caddy
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 84.0; d = 84.0;
module mw43_sae_caddy() {
    difference() {
        union() {
            cube([w, 30, 28]);
            translate([0, 28, 0]) cube([w, 28, 43]);
            translate([0, 54, 0]) cube([w, 30, 58]);
        }
        for (p=[[18,15,6.8,28],[42,15,8.0,28],[66,15,9.2,28],[18,42,10.0,43],[42,42,11.8,43],[66,42,13.4,43],[27,69,16.0,58],[57,69,19.3,58]])
            translate([p[0], p[1], 10]) cylinder(d=p[2], h=p[3], $fn=32);
    }
}
mw43_sae_caddy();
