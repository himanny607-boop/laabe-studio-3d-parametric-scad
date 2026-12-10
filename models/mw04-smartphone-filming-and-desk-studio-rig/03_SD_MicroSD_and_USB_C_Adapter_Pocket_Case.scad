// ============================================================================
// MW04-03: SD, MicroSD & USB-C Adapter Support-Free Sliding Pocket Case
// 100% Support-Free Design (45-Degree Dovetail Rails, Flat Bed Print)
// Holds: 3x Full-Size SD Cards + 4x MicroSD Cards + 1x USB-C Adapter/Dongle
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [Display / Export Part Selector] */
// Select which part(s) to render for slicing
render_part = "both"; // ["both":Base + Sliding Lid Side-by-Side, "base":Base Tray Only, "lid":Sliding Lid Only]

/* [Overall Case Dimensions] */
// Outer case width along X (mm)
case_width = 76.0; // [68:2:95]
// Outer case length along Y (mm)
case_length = 94.0; // [84:2:115]
// Base tray height along Z (mm)
base_height = 15.0; // [13:0.5:22]
// Sliding lid thickness (mm)
lid_thickness = 3.2; // [2.4:0.2:4.5]
// Wall perimeter thickness (mm)
wall_thick = 3.0; // [2.5:0.5:5.0]
// Floor thickness under card pockets (mm)
floor_thick = 2.4; // [1.8:0.2:4.0]
// Sliding dovetail rail clearance (mm) — 0.25mm recommended for 0.20mm layer height
rail_clearance = 0.25; // [0.15:0.05:0.45]

/* [Slot Fit Parameters] */
// Full-size SD card slot dimensions (standard SD: 24.0 x 32.0 x 2.1 mm)
sd_slot_w = 24.8;
sd_slot_t = 2.7;
sd_slot_depth = 10.5;
// MicroSD card slot dimensions (standard MicroSD: 11.0 x 15.0 x 1.0 mm)
microsd_slot_w = 11.8;
microsd_slot_t = 1.6;
microsd_slot_depth = 9.0;
// USB-C adapter / compact card reader cavity dimensions (mm)
adapter_w = 34.0; // [24:1:48]
adapter_l = 52.0; // [36:1:68]
adapter_depth = 11.5; // [9:0.5:16]

/* [Detailing] */
// Outer corner radius (mm)
corner_r = 4.0; // [2:0.5:7]
// Mesh smoothness
$fn = 40;

// Derived rail geometry (strictly 45-degree overhang — zero support!)
rail_h = 3.2;
rail_inward = rail_h; // 45 deg slope -> horizontal run equals vertical height

module rounded_box(w, l, h, r) {
    hull() {
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (w / 2 - r), sy * (l / 2 - r), 0])
                cylinder(h = h, r = r);
        }
    }
}

module dovetail_groove_profile(extra_gap) {
    // 2D cross-section in (X, Z) for the 45-deg lid sliding channel
    inner_half_w = case_width / 2 - wall_thick;
    z_bot = base_height - rail_h;
    z_top = base_height + 0.2;
    polygon(points = [
        [-(inner_half_w + rail_inward + extra_gap), z_bot - extra_gap],
        [ (inner_half_w + rail_inward + extra_gap), z_bot - extra_gap],
        [ (inner_half_w + extra_gap), z_top],
        [-(inner_half_w + extra_gap), z_top]
    ]);
}

module case_base_tray() {
    difference() {
        // Outer rounded shell
        rounded_box(case_width, case_length, base_height, corner_r);

        // 1. 45-degree sliding lid track open at the front (-Y) edge, closed at rear (+Y)
        translate([0, -case_length / 2 - 1.0, 0])
            rotate([-90, 0, 0])
                linear_extrude(height = case_length - wall_thick + 1.0)
                    mirror([0, 1, 0])
                        dovetail_groove_profile(rail_clearance);

        // 2. Front bevel entry notch for easy lid insertion
        translate([-(case_width / 2 - wall_thick), -case_length / 2 - 0.5, base_height - rail_h])
            cube([case_width - wall_thick * 2, wall_thick + 2.0, rail_h + 1.0]);

        // 3. Left column: 3x Full-Size SD card slots (angled vertical drop-in)
        sd_x = -case_width / 2 + wall_thick + sd_slot_w / 2 + 2.5;
        for (i = [0 : 2]) {
            y_pos = -case_length / 2 + 16.0 + i * 11.0;
            translate([sd_x - sd_slot_w / 2, y_pos - sd_slot_t / 2, base_height - rail_h - sd_slot_depth])
                cube([sd_slot_w, sd_slot_t, sd_slot_depth + 1.5]);
        }

        // 4. Lower-left / mid-left: 4x MicroSD card slots in a 2x2 grid
        for (col = [0 : 1], row = [0 : 1]) {
            mx = -case_width / 2 + wall_thick + 8.5 + col * 14.0;
            my = 12.0 + row * 11.0;
            translate([mx - microsd_slot_w / 2, my - microsd_slot_t / 2, base_height - rail_h - microsd_slot_depth])
                cube([microsd_slot_w, microsd_slot_t, microsd_slot_depth + 1.5]);
        }

        // 5. Right bay: USB-C adapter / OTG card reader main pocket with finger scoop
        bay_x = case_width / 2 - wall_thick - adapter_w / 2 - 2.5;
        bay_y = 2.0;
        bay_z = max(floor_thick, base_height - rail_h - adapter_depth);
        translate([bay_x, bay_y, bay_z])
            rounded_box(adapter_w, adapter_l, adapter_depth + 2.0, 3.0);

        // Thumb-pull finger notch at the front of the USB-C adapter bay
        translate([bay_x, bay_y - adapter_l / 2, base_height - rail_h - 4.0])
            cylinder(h = 6.0, d = 14.0);

        // 6. Subtle friction detent dimple on inside rear rail to keep lid closed
        for (sx = [-1, 1]) {
            translate([sx * (case_width / 2 - wall_thick - 0.3), -case_length / 2 + 9.0, base_height - rail_h / 2])
                sphere(r = 0.75);
        }
    }
}

module case_sliding_lid() {
    lid_len = case_length - wall_thick - 0.6;
    inner_half_w = case_width / 2 - wall_thick - rail_clearance;

    // Print lid upside-down / flat on Z=0 so 45-deg bevels face upward (100% support-free)
    difference() {
        union() {
            // 45-degree trapezoidal dovetail slider body
            rotate([-90, 0, 0])
                linear_extrude(height = lid_len)
                    polygon(points = [
                        [-(inner_half_w + rail_inward - rail_clearance), 0],
                        [ (inner_half_w + rail_inward - rail_clearance), 0],
                        [ (inner_half_w), -lid_thickness],
                        [-(inner_half_w), -lid_thickness]
                    ]);

            // Front flush pull lip cap
            translate([-inner_half_w, -1.8, 0])
                cube([inner_half_w * 2, 2.2, lid_thickness]);

            // Detent retention bumps matching base dimples
            for (sx = [-1, 1]) {
                translate([sx * (inner_half_w + 0.2), 8.5, lid_thickness / 2])
                    sphere(r = 0.65);
            }
        }

        // Tactile thumb grip grooves recessed into top face (Z = lid_thickness)
        for (g = [0 : 4]) {
            translate([-11.0, 10.0 + g * 3.2, lid_thickness - 0.7])
                cube([22.0, 1.4, 1.0]);
        }
    }
}

// Layout selection for single-plate support-free printing
if (render_part == "base") {
    case_base_tray();
} else if (render_part == "lid") {
    case_sliding_lid();
} else {
    // Both parts laid flat on Z = 0 build plate with clean spacing
    translate([-(case_width / 2 + 6.0), 0, 0])
        case_base_tray();
    translate([case_width / 2 + 6.0, -case_length / 2 + 2.0, 0])
        case_sliding_lid();
}
