// MW26: 5-Minute MX Switch & 6x2mm Magnet Tolerance Strip
strip_w = 86.0;
strip_d = 26.0;
strip_h = 10.0;

difference() {
    cube([strip_w, strip_d, strip_h]);
    translate([5.0, 6.0, 2.8]) cube([13.9, 13.9, 8.0]);   // Tight MX fit
    translate([24.0, 5.9, 2.8]) cube([14.1, 14.1, 8.0]); // Standard MX fit
    translate([43.2, 5.8, 2.8]) cube([14.3, 14.3, 8.0]); // Relaxed MX fit
    translate([65.0, 9.9, 7.6]) cube([6.2, 6.2, 3.0]);   // 6x2mm magnet snug
    translate([75.0, 9.8, 7.6]) cube([6.4, 6.4, 3.0]);   // 6x2mm magnet loose
}
