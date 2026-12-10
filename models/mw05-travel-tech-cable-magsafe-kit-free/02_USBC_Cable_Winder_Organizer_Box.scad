// ============================================================================
// MW05-02: Rotary USB-C Cable Winder & Travel Organizer Box (Parametric)
// Brand: Laabe Studio (QuanTong Master Inc)
// 100% Support-Free Design: Two-part print-flat housing + rotary grip spool
// Accommodates 1.0m to 2.0m braided USB-C / Lightning / MagSafe charging cables
// with dual chamfered cable exit notches and tactile grip ribs.
//
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [Cable & Capacity Parameters] */
// Outer housing diameter (mm) - 72mm fits 1m-1.5m cables; 84mm fits 2m braided cables
outer_diameter = 74.0; // [62:2:92]
// Inner winding height (mm)
cavity_height = 18.0; // [14:1:26]
// Cable jacket diameter + clearance (mm)
cable_slot_width = 5.4; // [4.0:0.2:7.5]

/* [Structural & Tolerance Parameters] */
// Shell wall thickness (mm)
wall_thickness = 2.6; // [2.0:0.2:3.6]
// Bottom & top floor thickness (mm)
floor_thickness = 2.4; // [1.8:0.2:3.4]
// Rotary spool radial clearance for smooth turning (mm)
rotary_clearance = 0.45; // [0.25:0.05:0.75]
// Lid snap-fit clearance (mm)
lid_clearance = 0.25; // [0.15:0.05:0.45]
// Number of ergonomic perimeter grip flutes
grip_flutes = 18; // [12:2:30]

/* [Print Plate Layout] */
// "print_flat" places Base, Rotary Spool, and Snap Lid side-by-side on Z=0
layout_mode = "print_flat"; // [print_flat, exploded]
part_gap = 12.0; // [6:2:20]

/* [Mesh Resolution] */
$fn = 64;

// Derived radii
outer_r = outer_diameter / 2;
inner_r = outer_r - wall_thickness;
spool_outer_r = inner_r - rotary_clearance;
hub_r = max(11.0, outer_r * 0.34);
total_h = cavity_height + floor_thickness * 2;

module grip_cylinder(r, h, flutes) {
    difference() {
        cylinder(h = h, r = r);
        for (i = [0 : flutes - 1]) {
            ang = i * 360 / flutes;
            rotate([0, 0, ang])
                translate([r + 0.5, 0, -0.5])
                    cylinder(h = h + 1, r = 1.4, $fn = 16);
        }
    }
}

// Part 1: Lower Outer Housing Cup with dual 180-deg chamfered USB-C exit channels
module lower_housing() {
    cup_h = floor_thickness + cavity_height;
    difference() {
        union() {
            // Chamfered 45-deg bottom edge for clean elephant-foot-free first layer
            cylinder(h = 1.2, r1 = outer_r - 1.2, r2 = outer_r);
            translate([0, 0, 1.2])
                grip_cylinder(outer_r, cup_h - 1.2, grip_flutes);
        }

        // Main cylindrical cable cavity
        translate([0, 0, floor_thickness])
            cylinder(h = cavity_height + 1.0, r = inner_r);

        // Center bottom finger-drive bore so user can spin spool with thumb
        translate([0, 0, -0.5])
            cylinder(h = floor_thickness + 1.0, r = hub_r * 0.72);

        // Dual opposing USB-C cable exit channels (45-deg top lead-in)
        for (ang = [0, 180]) {
            rotate([0, 0, ang]) {
                translate([inner_r - 2.0, -cable_slot_width / 2, floor_thickness + 1.5])
                    cube([wall_thickness + 6.0, cable_slot_width, cavity_height + 2.0]);
                // Chamfered entry flare
                translate([outer_r - 1.0, 0, cup_h - 1.0])
                    rotate([0, 45, 0])
                        cube([4.0, cable_slot_width + 2.2, 4.0], center = true);
            }
        }
    }

    // Internal step ring supporting the rotary spool smoothly
    translate([0, 0, floor_thickness])
        difference() {
            cylinder(h = 1.0, r = hub_r + 3.0);
            translate([0, 0, -0.2])
                cylinder(h = 1.4, r = hub_r * 0.72);
        }
}

// Part 2: Internal Rotary Cable Spool with center cable-midpoint pinch slot
module rotary_spool() {
    spool_h = cavity_height - 1.4;
    difference() {
        union() {
            // Lower flange disc (rides inside lower housing)
            cylinder(h = 1.8, r = spool_outer_r - 1.2);
            // Central winding hub drum
            cylinder(h = spool_h, r = hub_r);
            // Bottom thumb-turn boss protruding cleanly into housing base window
            translate([0, 0, 0])
                cylinder(h = spool_h + 1.2, r = hub_r * 0.68);
        }

        // Cable midpoint anchor slot cutting cleanly across the drum center
        translate([0, 0, 1.8 + (spool_h - 1.8) / 2])
            cube([hub_r * 2.4, cable_slot_width, spool_h], center = true);

        // Tactile thumb-turn cross recess on top of drive hub
        translate([0, 0, spool_h - 1.8]) {
            cube([hub_r * 1.05, 3.2, 4.0], center = true);
            cube([3.2, hub_r * 1.05, 4.0], center = true);
        }
    }
}

// Part 3: Support-Free Snap-In Upper Lid (prints upside-down flat on Z=0)
module upper_snap_lid() {
    lip_r = inner_r - lid_clearance;
    lip_h = 3.6;
    difference() {
        union() {
            // Chamfered top cap
            cylinder(h = 1.2, r1 = outer_r - 1.2, r2 = outer_r);
            translate([0, 0, 1.2])
                cylinder(h = floor_thickness - 1.2, r = outer_r);
            // Press-fit inner alignment skirt
            translate([0, 0, floor_thickness])
                difference() {
                    cylinder(h = lip_h, r = lip_r);
                    translate([0, 0, -0.2])
                        cylinder(h = lip_h + 0.6, r = lip_r - 2.0);
                }
        }

        // Top thumb-turn window matching the rotary spool drive hub
        translate([0, 0, -0.5])
            cylinder(h = floor_thickness + lip_h + 1.0, r = hub_r * 0.72 + rotary_clearance);

        // Clearance notches in lid skirt for dual opposing cables
        for (ang = [0, 180]) {
            rotate([0, 0, ang])
                translate([lip_r - 3.5, -(cable_slot_width + 1.0) / 2, floor_thickness - 0.1])
                    cube([6.0, cable_slot_width + 1.0, lip_h + 1.0]);
        }
    }
}

if (layout_mode == "print_flat") {
    // All 3 parts print flat on Z=0 with zero supports
    translate([-(outer_diameter + part_gap), 0, 0])
        lower_housing();
    rotary_spool();
    translate([outer_diameter + part_gap, 0, 0])
        upper_snap_lid();
} else {
    // Exploded assembly view
    lower_housing();
    translate([0, 0, floor_thickness + 10])
        rotary_spool();
    translate([0, 0, total_h + 26])
        rotate([180, 0, 0])
            upper_snap_lid();
}
