// ============================================================================
// MW14: Bambu Lab A1 / P1S / X1C Magnetic Nozzle, Silicone Sock & Hex Caddy
// Publisher: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/
// Zero-Support Parametric Design for MakerWorld Parametric Model Maker
// ============================================================================

/* [Overall Dimensions] */
caddy_width = 148.0;     // [120:1:200] Total X width (mm)
caddy_depth = 88.0;      // [70:1:120] Total Y depth (mm)
caddy_height = 22.0;     // [18:1:32] Total Z height (mm)
corner_radius = 4.0;     // [1:0.5:8] Outer corner rounding (mm)

/* [Hardware & Magnet Tolerances] */
magnet_diameter = 6.2;   // [5.8:0.05:6.6] Press-fit hole for 6x2mm magnets (mm)
magnet_depth = 2.2;      // [1.8:0.1:3.0] Recess depth for 6x2mm magnets (mm)
nozzle_bay_w = 27.0;     // [22:0.5:32] Width per Bambu hotend assembly bay (mm)
nozzle_bay_d = 32.0;     // [28:0.5:38] Depth per Bambu hotend assembly bay (mm)
sock_well_d = 14.4;      // [12:0.2:16] Silicone sock pocket diameter (mm)
hex_slot_w = 5.2;        // [4.0:0.2:6.5] Hex wrench / unclog needle slot width (mm)

$fn = 48;

module rounded_block(w, d, h, r) {
    hull() {
        for (px = [r, w - r], py = [r, d - r])
            translate([px, py, 0]) cylinder(h = h, r = r);
    }
}

module bambu_nozzle_magnetic_caddy() {
    difference() {
        rounded_block(caddy_width, caddy_depth, caddy_height, corner_radius);

        // 4x Bambu A1 / P1S / X1C Hotend & Nozzle Bays (0.2 / 0.4 / 0.6 / 0.8 mm)
        for (k = [0 : 3]) {
            translate([10 + k * 33, 10, 6.5])
                cube([nozzle_bay_w, 12.0, caddy_height]);
            translate([10 + k * 33, 22, 10.0])
                cube([nozzle_bay_w, nozzle_bay_d - 12.0, caddy_height]);
        }

        // 4x Silicone Sock Circular Wells
        for (k = [0 : 3]) {
            translate([19 + k * 17.5, 64, 8.0])
                cylinder(h = caddy_height, d = sock_well_d);
        }

        // 3x Hex Key (H1.5 / H2.0 / H2.5) & Needle Channels + Thumb Scoop
        for (ry = [54, 63, 72]) {
            translate([84, ry - hex_slot_w / 2, 11.5])
                cube([54, hex_slot_w, caddy_height]);
        }
        translate([106, 49, 9.5])
            cube([12, 30, caddy_height]);

        // 4x Bottom 6x2mm Neodymium Magnet Pockets
        for (mx = [14, caddy_width - 14], my = [14, caddy_depth - 14]) {
            translate([mx, my, -0.05])
                cylinder(h = magnet_depth + 0.05, d = magnet_diameter);
        }
    }
}

bambu_nozzle_magnetic_caddy();
