// MW32 Under-Desk 4-Channel USB-C Cable Retention Comb
comb_w = 96.0; comb_d = 28.0; comb_h = 14.0;
difference() {
    cube([comb_w, comb_d, comb_h]);
    for (k = [0:3])
        translate([10.8 + k*22.0, 6.0, 4.5]) cube([8.4, 24.0, 12.0]);
}
