// MW46 Part 2: Gridfinity 2x1 3-Bay Magnetic Screw & Parts Sorting Dish
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 18.0;
module mw46_screw_dish() {
    difference() {
        cube([lx, ly, h]);
        for (b=[0:2]) {
            translate([5 + b*25.5, 5.5, 6.5]) cube([22.5, 31.0, 14]);
            translate([16.25 + b*25.5, 21.0, 4.5]) cylinder(r=4.2, h=4, $fn=32);
        }
    }
}
mw46_screw_dish();
