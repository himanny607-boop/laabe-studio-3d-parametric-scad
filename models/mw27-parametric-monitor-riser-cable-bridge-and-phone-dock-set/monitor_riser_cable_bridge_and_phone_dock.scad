// MW27: Parametric Monitor Riser Cable Bridge & Angled Phone Charging Dock Set
// Brand: Laabe Studio (QuanTong Master Inc)
// Units: millimeters (mm)

bridge_w = 210.0;
bridge_d = 78.0;
bridge_h = 44.0;
tunnel_h = 26.0;
comb_w = 5.6;

dock_w = 86.0;
dock_d = 98.0;
dock_h = 72.0;

module monitor_riser_cable_bridge() {
    difference() {
        cube([bridge_w, bridge_d, bridge_h]);
        translate([36.0, -1, -1]) cube([138.0, bridge_d + 2, tunnel_h + 1]);
        translate([32.0, 8.0, 38.5]) cube([146.0, 40.0, 10.0]);
        for (k = [0:4])
            translate([49.2 + k * 26.5, 54.0, 34.5]) cube([comb_w, 25.0, 12.0]);
    }
}

module angled_phone_charging_dock() {
    difference() {
        cube([dock_w, dock_d, dock_h]);
        translate([36.0, 20.0, -1]) cube([14.0, dock_d, 6.5]);
        translate([36.0, -1, 11.0]) cube([14.0, 65.0, 65.0]);
    }
}

monitor_riser_cable_bridge();
translate([225, 0, 0]) angled_phone_charging_dock();
