// MW21: Parametric Mac Mini M4 / M4 Pro Under-Desk Airflow Mount (OpenSCAD)
// Designed around exact 127 x 127 x 50 mm Mac Mini M4 chassis with 7 bottom airflow ducts

chassis_w = 127.0;
chassis_h = 50.0;
clearance = 0.6;
wall = 5.0;
flange_w = 15.0;
base_h = 10.5;
total_w = chassis_w + 2 * clearance + 2 * wall + 2 * flange_w;

module mac_mini_m4_cradle() {
    difference() {
        union() {
            // Mounting flanges
            cube([total_w, 135, base_h]);
            // Cradle body
            translate([flange_w, 0, 0]) cube([total_w - 2 * flange_w, 135, base_h + chassis_h - 4.5]);
        }
        // Main Mac Mini M4 cavity (open front)
        translate([flange_w + wall, -0.1, base_h])
            cube([chassis_w + 2 * clearance, 130.1, chassis_h + 10]);
        // 7 Longitudinal bottom airflow cooling ducts
        for (i = [0:6]) {
            translate([flange_w + wall + 8 + i * 16, 5, 5.0])
                cube([8, 125, base_h]);
        }
        // Rear exhaust & port relief cutout
        translate([flange_w + wall + 22, 129, 18.0])
            cube([76, 8, 45]);
        // 4 Blind mounting locator dimples (for #6 wood screws or VHB alignment)
        for (px = [7.5, total_w - 7.5], py = [25, 110]) {
            translate([px, py, 5.5]) cylinder(h=6, r=4.0, $fn=24);
        }
    }
}

mac_mini_m4_cradle();
