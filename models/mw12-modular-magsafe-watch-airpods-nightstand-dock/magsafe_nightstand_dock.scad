// ============================================================================
// MW12: Modular 3-in-1 MagSafe + Apple Watch + AirPods Nightstand Dock
// Brand: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/
// Print Mode: 100% Support-Free (Flat on build plate, 0.20mm layer height)
// ============================================================================

/* [Primary Dimensions (mm)] */
dock_width       = 168.0;
dock_depth       = 94.0;
plinth_height    = 15.0;
tower_height     = 92.0;
tower_angle_deg  = 53.4;  // Ergonomic StandBy viewing angle, zero-support slope

/* [Charger Puck Clearances (Edit after running 5-Min Tolerance Strip)] */
magsafe_puck_dia = 56.2;  // Standard Apple MagSafe (56.0mm + 0.20mm clearance)
magsafe_depth    = 6.2;
watch_puck_dia   = 28.3;  // Standard Apple Watch Magnetic Puck (28.0mm + 0.30mm)
watch_depth      = 6.4;
airpods_tray_w   = 33.0;
airpods_tray_d   = 41.0;
airpods_depth    = 5.8;
cable_slot_w     = 4.6;

$fn = 72;

module rounded_box(w, d, h, r=4.0) {
    hull() {
        for (x = [r, w - r])
            for (y = [r, d - r])
                translate([x, y, 0]) cylinder(r=r, h=h);
    }
}

module magsafe_nightstand_dock() {
    difference() {
        union() {
            // Architectural base plinth
            rounded_box(dock_width, dock_depth, plinth_height, r=4.0);

            // Front anti-slip phone stop lip (Portrait + StandBy Landscape)
            translate([55, 11.5, 0])
                rounded_box(58, 8.0, 22.5, r=2.5);

            // Center 100% support-free inclined MagSafe tower
            translate([52.5, 22, 0])
                hull() {
                    rounded_box(63, 60, plinth_height, r=5.0);
                    translate([0, 48, 0])
                        rounded_box(63, 12, tower_height, r=5.0);
                }

            // Left Apple Watch ergonomic tilted pedestal
            translate([8, 22, 0])
                hull() {
                    rounded_box(38, 52, 26, r=5.0);
                    translate([0, 38, 0])
                        rounded_box(38, 14, 44, r=5.0);
                }

            // Right AirPods Pro raised rim frame
            translate([120.5, 22, 0])
                rounded_box(41, 50, 19.5, r=6.0);
        }

        // MagSafe circular puck recess (angled flush with tower face)
        translate([84, 53, 55])
            rotate([-(90 - tower_angle_deg), 0, 0])
                cylinder(d=magsafe_puck_dia, h=magsafe_depth + 4.0, center=true);

        // MagSafe hidden cable channel
        translate([84 - cable_slot_w/2, 65, plinth_height - 5.5])
            cube([cable_slot_w, 22, 60]);

        // Apple Watch circular puck recess
        translate([27, 48, 36])
            rotate([-22.8, 0, 0])
                cylinder(d=watch_puck_dia, h=watch_depth + 4.0, center=true);

        // Watch cable exit groove
        translate([27 - cable_slot_w/2, 58, plinth_height - 5.2])
            cube([cable_slot_w, 29, 32]);

        // AirPods recessed dish + front finger pickup scoop
        translate([124.5, 26.5, 19.5 - airpods_depth])
            rounded_box(airpods_tray_w, airpods_tray_d, airpods_depth + 2.0, r=5.0);
        translate([141, 22, 18.0])
            scale([1.5, 1.0, 0.8]) sphere(r=5.5);

        // Rear integrated 3-cable routing trench + center exit
        translate([20, 84.0, plinth_height - 7.2])
            cube([128, 6.5, 10]);
        translate([78, 86.5, plinth_height - 7.2])
            cube([12, 10, 10]);
    }
}

magsafe_nightstand_dock();
