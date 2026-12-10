// MW68 Part 2: 6-Socket Hot-Air Rework Nozzle Turret Insert (858D / Quick)
// Laabe Studio (QuanTong Master Inc)
turret_w = 80.0; turret_d = 76.0; turret_h = 26.0;

module nozzle_turret() {
    difference() {
        cube([turret_w, turret_d, turret_h]);
        for (pt = [[20,20,9.5],[40,20,8.5],[60,20,7.5],[20,52,10.5],[40,52,9.0],[60,52,8.0]])
            translate([pt[0], pt[1], 6]) cylinder(h=22, r=pt[2], $fn=48);
    }
}
nozzle_turret();
