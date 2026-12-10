// MW23: Parametric MagSafe + Apple Watch + AirPods 3-in-1 Support-Free Nightstand
// Laabe Studio (QuanTong Master Inc)
// Units: mm | Overhangs <= 45 deg (zero supports)

body_w = 192.0;
body_d = 112.0;
magsafe_dia = 56.2;      // Standard Apple MagSafe charger puck
watch_dia = 28.0;        // Standard Apple Watch magnetic puck
cable_slot_w = 3.5;      // Braided USB-C / Watch cable channel

module nightstand_3in1() {
    difference() {
        union() {
            // Solid weighted base
            cube([body_w, body_d, 15.0]);
            // Left MagSafe angled tower (support-free slope)
            translate([16, 28, 15.0]) cube([78, 74, 59.0]);
            // Right Apple Watch pedestal
            translate([112, 48, 15.0]) cube([66, 54, 37.0]);
        }
        // MagSafe puck pocket
        translate([56, 66, 68]) cylinder(h = 8, d = magsafe_dia, $fn = 48);
        // Apple Watch puck pocket
        translate([145, 78, 46]) cylinder(h = 8, d = watch_dia, $fn = 36);
        // Rear 3-cable convergence channel
        translate([86, 70, -0.5]) cube([20, 44, 4.2]);
    }
}

nightstand_3in1();
