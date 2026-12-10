// MW84 Part 2: Power Brick Airflow Saddle Clamp
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
bw = 136.0; bd = 76.0; bh = 48.0;

module power_brick_saddle() {
    difference() {
        union() {
            cube([bw, bd, 13.0]);
            translate([16.0, 0.0, 0.0]) cube([104.0, bd, bh]);
        }
        translate([20.0, 8.0, 17.0]) cube([96.0, 60.0, bh]);
        translate([14.0, 26.0, 32.0]) cube([108.0, 24.0, bh]);
        for (sx = [8.0, 128.0], sy = [20.0, 56.0]) {
            translate([sx, sy, -1.0]) cylinder(h=16.0, r=2.3, $fn=28);
        }
    }
}
power_brick_saddle();
