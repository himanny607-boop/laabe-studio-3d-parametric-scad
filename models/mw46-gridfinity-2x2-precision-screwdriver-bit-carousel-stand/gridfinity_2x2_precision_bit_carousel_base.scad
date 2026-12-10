// MW46 Part 1: Gridfinity 2x2 Precision Screwdriver & 24-Bit Carousel Stand
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 28.0;
module mw46_carousel() {
    difference() {
        cube([lx, ly, h]);
        translate([lx/2, ly/2, 6]) cylinder(r=8.8, h=24, $fn=48);
        for (k=[0:7]) {
            a = k * 45;
            translate([lx/2 + 21.5*cos(a), ly/2 + 21.5*sin(a), 8.5]) cylinder(r=2.5, h=22, $fn=24);
        }
        for (k=[0:15]) {
            a = k * 22.5 + 11.25;
            translate([lx/2 + 33.5*cos(a), ly/2 + 33.5*sin(a), 7.0]) cylinder(r=2.5, h=22, $fn=24);
        }
    }
}
mw46_carousel();
