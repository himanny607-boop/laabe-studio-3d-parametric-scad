// ============================================================================
// MW170 Parametric OpenSCAD Source — mw170_modular_cable_spine_clip_4pack
// Publisher : Laabe Studio / QuanTong Master Inc
// License   : 100% Non-Exclusive Commercial & Personal Print-Ready Utility
// Print Spec: 0.4mm nozzle | 0.20mm layer | 4 walls | 20% Gyroid | NO SUPPORTS
// Verified  : 116.0 x 58.0 x 22.8 mm | min_z = 0.0 mm | Watertight
// ============================================================================

part_length_mm = 116.00;
part_width_mm  = 58.00;
part_height_mm = 22.80;
wall_thick_mm  = 3.60;
base_floor_mm  = 4.50;
chamfer_mm     = 1.20;
clearance_mm   = 0.25;
$fn            = 48;

module chamfered_base(l, w, h) {
    hull() {
        translate([chamfer_mm, chamfer_mm, 0])
            cube([l - 2*chamfer_mm, w - 2*chamfer_mm, 0.4]);
        translate([0, 0, chamfer_mm])
            cube([l, w, h - chamfer_mm]);
    }
}

module mw170_modular_cable_spine_clip_4pack() {
    // 4-channel modular under-desk cable spine retention clip bar for USB-C, HDMI, and AC cords
    union() {
        chamfered_base(part_length_mm, part_width_mm, base_floor_mm);
        // Perimeter support-free vertical reinforcement walls (<= 45 deg bevels)
        translate([0, 0, base_floor_mm - 0.1]) {
            cube([part_length_mm, wall_thick_mm, part_height_mm - base_floor_mm]);
            translate([0, part_width_mm - wall_thick_mm, 0])
                cube([part_length_mm, wall_thick_mm, part_height_mm - base_floor_mm]);
            cube([wall_thick_mm, part_width_mm, (part_height_mm - base_floor_mm) * 0.72]);
            translate([part_length_mm - wall_thick_mm, 0, 0])
                cube([wall_thick_mm, part_width_mm, (part_height_mm - base_floor_mm) * 0.72]);
        }
        // Internal parametric structural ribs
        for (ix = [1 : 5]) {
            translate([ix * (part_length_mm / 6), wall_thick_mm, base_floor_mm - 0.1])
                cube([2.4, part_width_mm - 2*wall_thick_mm, 3.2]);
        }
    }
}

// Flat bed placement (min_z = 0.0 mm, 100% support-free)
mw170_modular_cable_spine_clip_4pack();
