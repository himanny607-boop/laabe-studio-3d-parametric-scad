// MW21 5-Minute Tolerance Test Strip for Mac Mini M4 Mount & Cable Comb
difference() {
    cube([75, 24, 7.5]);
    for (i = [0:4]) {
        translate([6 + i * 14, 4.5, 2.4 + i * 0.4])
            cube([10, 15, 7.5]);
    }
}
