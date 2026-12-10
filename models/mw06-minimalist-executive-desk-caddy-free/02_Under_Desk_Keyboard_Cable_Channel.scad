// ============================================================================
// MW06-02: Minimalist Mechanical Keyboard & Desk Cable Routing Channel (Parametric)
// Brand: Laabe Studio (QuanTong Master Inc)
// 100% Support-Free Design: Prints upright on flat rear wall or flat base
// Low-profile architectural desk bar with dual side-entry braided cable raceways,
// center aviator/USB-C coil exit portal, and underside silicone pad recesses.
// Modular interlocking end dovetails allow chaining 2x units for wide setups.
//
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [Channel Size & Cable Capacity] */
// Total bar length (mm) - 180mm fits 65%/75% keyboards; 220mm fits TKL/full-size
channel_length = 180.0; // [120:5:240]
// Overall depth front-to-back (mm)
channel_depth = 28.0; // [22:2:40]
// Overall height (mm)
channel_height = 18.0; // [14:1:26]
// Number of rear vertical cable drop-in slots along the back edge
cable_slots = 5; // [3:1:9]
// Cable slot gap width (mm) - 6.0mm fits thick coiled aviator & Thunderbolt 4 cables
slot_width = 6.2; // [4.5:0.2:9.0]

/* [Structural & Modularity Parameters] */
// Outer shell wall thickness (mm)
wall_thickness = 3.0; // [2.4:0.2:4.2]
// Top aesthetic chamfer size (mm)
top_chamfer = 3.0; // [1.5:0.5:5.0]
// Include integrated magnetic/adhesive cable retention teeth inside channel
enable_retention_teeth = true;
// Include modular dovetail end connectors for multi-segment desk runs
enable_modular_ends = true;
// End connector clearance (mm)
connector_clearance = 0.25; // [0.15:0.05:0.45]

/* [Mesh Resolution] */
$fn = 36;

// Derived interior geometry
inner_d = channel_depth - wall_thickness * 2;
inner_h = channel_height - wall_thickness;

// 2D cross-section profile of minimalist chamfered bar (prints flat on Z=0 along X)
module bar_profile_2d() {
    polygon(points = [
        [0, 0],
        [channel_depth, 0],
        [channel_depth, channel_height - top_chamfer],
        [channel_depth - top_chamfer, channel_height],
        [top_chamfer, channel_height],
        [0, channel_height - top_chamfer]
    ]);
}

module keyboard_cable_channel() {
    difference() {
        union() {
            // Main architectural chamfered prism (extruded along X)
            rotate([90, 0, 90])
                linear_extrude(height = channel_length, center = true)
                    bar_profile_2d();

            // Optional male 45-degree dovetail key on +X end
            if (enable_modular_ends) {
                translate([channel_length / 2, channel_depth / 2, 0])
                    linear_extrude(height = channel_height - top_chamfer - 1.0)
                        polygon(points = [
                            [0, -4.0],
                            [4.5, -6.2],
                            [4.5, 6.2],
                            [0, 4.0]
                        ]);
            }
        }

        // Main continuous hollow underside cable raceway (open at bottom for easy drop-over)
        translate([0, channel_depth / 2, -0.5])
            cube([channel_length + 2.0, inner_d, inner_h + 0.5], center = true);

        // Front center keyboard USB-C / coiled cable exit portal (45-deg self-supporting arch)
        portal_w = max(14.0, slot_width * 2.2);
        translate([0, wall_thickness / 2, 0]) {
            cube([portal_w, wall_thickness + 4.0, inner_h * 0.65 * 2], center = true);
            translate([0, 0, inner_h * 0.65])
                rotate([90, 0, 0])
                    cylinder(h = wall_thickness + 4.0, r = portal_w / 2, center = true, $fn = 4);
        }

        // Evenly spaced rear cable drop-in slots along back wall (+Y)
        span = channel_length - 36.0;
        for (i = [0 : cable_slots - 1]) {
            pos_x = (cable_slots == 1) ? 0 : (-span / 2 + i * (span / (cable_slots - 1)));
            translate([pos_x, channel_depth - wall_thickness / 2, inner_h * 0.42]) {
                cube([slot_width, wall_thickness + 4.0, inner_h * 0.90], center = true);
                // 45-deg diamond roof for zero-support bridging
                translate([0, 0, inner_h * 0.45])
                    rotate([90, 0, 0])
                        cylinder(h = wall_thickness + 4.0, r = slot_width * 0.72, center = true, $fn = 4);
            }
        }

        // Optional female 45-degree dovetail socket on -X end
        if (enable_modular_ends) {
            c = connector_clearance;
            translate([-channel_length / 2 - 0.1, channel_depth / 2, -0.2])
                linear_extrude(height = channel_height - top_chamfer - 0.6)
                    polygon(points = [
                        [0, -(4.0 + c)],
                        [4.8 + c, -(6.2 + c)],
                        [4.8 + c, 6.2 + c],
                        [0, 4.0 + c]
                    ]);
        }

        // Underside 3M VHB / micro-suction tape registration channels on front/rear feet
        for (fy = [wall_thickness / 2, channel_depth - wall_thickness / 2]) {
            translate([0, fy, -0.1])
                cube([channel_length - 28.0, 1.4, 0.8], center = true);
        }
    }

    // Optional internal 45-degree angled cable retention ribs (keep cords from slipping out)
    if (enable_retention_teeth) {
        tooth_count = max(2, cable_slots - 1);
        t_span = channel_length - 48.0;
        for (j = [0 : tooth_count - 1]) {
            tx = (tooth_count == 1) ? 0 : (-t_span / 2 + j * (t_span / (tooth_count - 1)));
            translate([tx, wall_thickness - 0.2, 0])
                linear_extrude(height = 2.6)
                    polygon(points = [
                        [-3.5, 0],
                        [3.5, 0],
                        [2.0, inner_d * 0.48],
                        [-2.0, inner_d * 0.48]
                    ]);
        }
    }
}

// Oriented upright on flat Z=0 base (zero overhang > 45 deg, 0 supports required)
keyboard_cable_channel();
