// MW17 Parametric Under-Desk Universal Power Brick & USB-C Hub Modular Cooling Bracket
// Brand: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/tools/
// 100% Zero-Support FDM Engineered | MakerWorld Parametric Model Maker Ready

/* [Overall Bracket Dimensions (mm)] */
total_width = 176.0;
total_depth = 104.0;
wall_height = 32.0;

/* [Bay 1: Power Brick Cradle (65W-240W)] */
brick_bay_w = 80.0;
brick_bay_d = 88.0;
brick_fin_pitch = 8.0;

/* [Bay 2: USB-C / Thunderbolt Hub Cradle] */
hub_bay_w = 44.0;
hub_bay_d = 88.0;
hub_fin_pitch = 8.5;

/* [Mounting Flanges & Cable Routing] */
flange_w = 16.0;
flange_h = 10.0;
screw_countersink_d = 9.2; // M4 countersunk head
cable_notch_w = 9.0;

$fn = 48;

module underdesk_bracket() {
    difference() {
        // Main body + mounting wings
        union() {
            translate([flange_w, 0, 0])
                cube([total_width - 2 * flange_w, total_depth, wall_height]);
            cube([total_width, total_depth, flange_h]);
        }
        // Bay 1: Power Brick cavity
        translate([21, 8, 5.0]) cube([brick_bay_w, brick_bay_d, wall_height]);
        // Bay 2: USB-C Hub cavity
        translate([111, 8, 6.0]) cube([hub_bay_w, hub_bay_d, wall_height]);
        // Front & back airflow cutouts
        translate([28, -1, 18.0]) cube([66, total_depth + 2, wall_height]);
        translate([118, -1, 18.0]) cube([30, total_depth + 2, wall_height]);
        // 3 center divider cable routing notches
        for (cy = [24, 52, 80])
            translate([100, cy - cable_notch_w / 2, 17.0])
                cube([12, cable_notch_w, wall_height]);
        // 4x M4 countersunk mounting pockets
        for (mx = [8, total_width - 8], my = [24, 80])
            translate([mx, my, 3.6]) cylinder(d=screw_countersink_d, h=flange_h);
    }
    // Passive convection cooling fins in Bay 1
    for (fx = [24 : brick_fin_pitch : 96])
        translate([fx, 10, 5.0]) cube([2.2, brick_bay_d - 4, 3.0]);
    // Passive convection cooling fins in Bay 2
    for (fy = [12 : hub_fin_pitch : 92])
        translate([113, fy, 6.0]) cube([hub_bay_w - 4, 2.2, 2.6]);
}

underdesk_bracket();
