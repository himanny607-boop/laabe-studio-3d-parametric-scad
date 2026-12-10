// MW27: 5-Minute Cable Comb & USB-C Connector Tolerance Strip
difference() {
    cube([88.0, 26.0, 11.0]);
    translate([6.0, 6.0, 3.0]) cube([4.2, 22.0, 10.0]);   // Thin USB cord
    translate([18.0, 6.0, 3.0]) cube([5.5, 22.0, 10.0]);  // Braided USB-C
    translate([32.0, 6.0, 3.0]) cube([7.0, 22.0, 10.0]);  // HDMI / DP cord
    translate([52.0, 9.3, 3.0]) cube([13.2, 7.4, 10.0]);  // USB-C plug boot
}
