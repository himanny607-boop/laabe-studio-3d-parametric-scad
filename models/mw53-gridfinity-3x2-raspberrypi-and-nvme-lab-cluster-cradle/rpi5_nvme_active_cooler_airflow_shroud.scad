// MW53 Part 2: Raspberry Pi 5 Active Cooler Airflow Shroud & GPIO Guide
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 92.0; ly = 62.0; h = 22.0;
module mw53_airflow_shroud() {
    difference() {
        cube([lx, ly, h]);
        translate([42.0, 31.0, 7.0]) cylinder(r=20.5, h=18.0, $fn=48);
        translate([10.0, 4.0, 9.0]) cube([64.0, 7.5, 16.0]);
        for (sy = [12.0, 26.0, 42.0]) translate([70.0, sy, 10.5]) cube([16.0, 8.0, 14.0]);
    }
}
mw53_airflow_shroud();
