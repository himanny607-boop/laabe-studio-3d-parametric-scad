// ============================================================================
// MW06-01: Minimalist Executive 3-in-1 Card Holder + Pen Cup + MagSafe Dock
// Brand: Laabe Studio (QuanTong Master Inc)
// 100% Support-Free Architectural Monolith: Prints upright on flat base (Z=0)
// Combines: (1) 60-deg MagSafe charger angled dock with rear cable trough,
// (2) Architectural fluted fountain/stylus pen cup, (3) Front tiered business
// card tray (fits 3.5x2.0" US & 90x55mm EU/JP executive cards).
//
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [MagSafe Charger Dock Fit] */
// MagSafe / Qi2 puck diameter (mm) - Apple MagSafe is 56.0mm; 56.5mm snug fit
magsafe_diameter = 56.5; // [54.0:0.1:62.0]
// MagSafe puck recess depth (mm) - Apple MagSafe is 5.3mm
magsafe_depth = 5.6; // [4.8:0.2:7.5]
// Charging cable exit channel width (mm)
cable_channel_width = 5.2; // [4.0:0.2:7.5]
// Phone standby angle from desk horizontal (degrees, 58 to 68 -> <=32 deg overhang)
dock_angle = 62.0; // [58:1:68]

/* [Executive Card Tray & Pen Cup] */
// Business card bay internal width (mm) - 94mm fits US (89mm) & JP/EU (91mm)
card_bay_width = 94.0; // [90:1:102]
// Business card bay stack depth (mm) - holds ~45 thick 350gsm cards
card_bay_depth = 20.0; // [14:1:30]
// Pen cup internal width (mm)
pen_cup_width = 54.0; // [42:2:70]
// Pen cup height (mm)
pen_cup_height = 88.0; // [72:2:108]
// Wall & partition thickness (mm)
wall_thickness = 3.2; // [2.6:0.2:4.5]
// Base floor thickness (mm)
base_thickness = 4.0; // [3.0:0.5:6.0]
// Outer corner radius (mm)
corner_radius = 6.0; // [3:1:10]

/* [Mesh Resolution] */
$fn = 56;

// Derived footprint dimensions
dock_w = magsafe_diameter + 18.0;
total_w = dock_w + pen_cup_width + wall_thickness * 3;
total_d = 98.0;
dock_height = 96.0;

module rounded_box(w, d, h, r) {
    linear_extrude(height = h)
        offset(r = r)
            offset(delta = -r)
                square([w, d], center = false);
}

module executive_3in1_caddy() {
    difference() {
        union() {
            // 1. Unified heavy architectural plinth base with 45-deg bottom chamfer
            hull() {
                translate([1.2, 1.2, 0])
                    rounded_box(total_w - 2.4, total_d - 2.4, 0.2, max(1, corner_radius - 1.2));
                translate([0, 0, 1.2])
                    rounded_box(total_w, total_d, 0.2, corner_radius);
            }
            translate([0, 0, 1.2])
                rounded_box(total_w, total_d, base_thickness + 18.0, corner_radius);

            // 2. Left Zone: Solid 62-degree angled MagSafe wedge pedestal (0 supports)
            dock_x0 = wall_thickness;
            translate([dock_x0, total_d - 64.0, base_thickness]) {
                rotate([90, 0, 90])
                    linear_extrude(height = dock_w)
                        polygon(points = [
                            [0, 0],
                            [64.0, 0],
                            [64.0, dock_height],
                            [64.0 - dock_height / tan(dock_angle) - 10.0, dock_height],
                            [0, 14.0]
                        ]);
            }

            // 3. Right Zone: Minimalist Architectural Pen & Stylus Tower
            pen_x0 = dock_w + wall_thickness * 2;
            translate([pen_x0, total_d - 64.0, base_thickness])
                rounded_box(pen_cup_width + wall_thickness, 64.0, pen_cup_height, 5.0);
        }

        // A. Front Tiered Business Card Tray Cavity (spans front of dock + pen zone)
        card_x0 = (total_w - card_bay_width) / 2;
        translate([card_x0, wall_thickness + 1.5, base_thickness])
            cube([card_bay_width, card_bay_depth, 32.0]);

        // Front thumb-access scoop cutout in front bezel for effortless card pickup
        translate([total_w / 2, -1.0, base_thickness + 18.5])
            rotate([-90, 0, 0])
                cylinder(h = wall_thickness + 6.0, r = 16.0);

        // B. Pen Cup Dual-Compartment Interior (fountain pens + Apple Pencil / highlighter)
        pen_x0 = dock_w + wall_thickness * 2;
        translate([pen_x0 + wall_thickness, total_d - 64.0 + wall_thickness, base_thickness])
            cube([pen_cup_width - wall_thickness, 64.0 - wall_thickness * 2, pen_cup_height + 4.0]);

        // Decorative subtle vertical architectural flutes on right exterior face
        for (k = [0 : 5]) {
            translate([total_w + 0.4, total_d - 56.0 + k * 9.0, base_thickness + 8.0])
                cylinder(h = pen_cup_height - 14.0, r = 1.2, $fn = 16);
        }

        // C. Precision MagSafe Puck Pocket + Rear Cable Tunnel + Thumb Eject Bore
        dock_cx = wall_thickness + dock_w / 2;
        translate([dock_cx, total_d - 42.0, base_thickness + dock_height * 0.56]) {
            rotate([-(90 - dock_angle), 0, 0]) {
                // Circular MagSafe puck recess facing forward (-Y normal)
                rotate([90, 0, 0])
                    cylinder(h = magsafe_depth + 4.0, r = magsafe_diameter / 2, center = false);

                // Rear teardrop-style thumb-eject hole (allows popping puck out cleanly)
                rotate([-90, 0, 0])
                    cylinder(h = 46.0, r = 8.5, center = false);

                // Vertical cable drop channel down to base rear exit
                translate([-cable_channel_width / 2, -magsafe_depth - 1.0, -dock_height])
                    cube([cable_channel_width, 16.0, dock_height]);
            }
        }

        // Rear bottom base cable exit trough (flush to desk so caddy sits flat)
        translate([dock_cx - cable_channel_width / 2, total_d - 36.0, -0.5])
            cube([cable_channel_width, 40.0, base_thickness + 5.0]);

        // Four underside silicone foot recesses (10mm dia x 1.2mm deep)
        for (fx = [14.0, total_w - 14.0], fy = [14.0, total_d - 14.0]) {
            translate([fx, fy, -0.1])
                cylinder(h = 1.3, r = 5.2, $fn = 24);
        }
    }
}

executive_3in1_caddy();
