// MW71 Part 3: Test Lead Wrap Spool & Strain Relief Saddle
// Laabe Studio (QuanTong Master Inc)
spool_w = 118.0; spool_d = 34.0; spool_h = 16.0;

module lead_wrap_saddle() {
    difference() {
        cube([spool_w, spool_d, spool_h]);
        translate([16, 6, 7.5]) cube([86, 22, 10]);
        translate([4, 11, 11]) cube([9, 12, 6]);
        translate([105, 11, 11]) cube([9, 12, 6]);
    }
}
lead_wrap_saddle();
