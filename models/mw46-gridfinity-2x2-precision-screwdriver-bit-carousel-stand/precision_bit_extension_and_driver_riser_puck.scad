// MW46 Part 3: 64mm Portable 12-Bit & Extension Rod Desk Riser Puck
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 64.0; ly = 64.0; h = 22.0;
module mw46_desk_puck() {
    difference() {
        cube([lx, ly, h]);
        translate([lx/2, ly/2, 6]) cylinder(r=6.2, h=18, $fn=36);
        for (k=[0:11]) {
            a = k * 30;
            translate([lx/2 + 18.5*cos(a), ly/2 + 18.5*sin(a), 7.5]) cylinder(r=2.5, h=18, $fn=24);
        }
    }
}
mw46_desk_puck();
