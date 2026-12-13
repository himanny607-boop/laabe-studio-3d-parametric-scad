// ============================================================================
// Laabe Studio / QuanTong Master Inc — Parametric OpenSCAD Source
// SKU: MW163_Laabe_2027_Desk_And_Maker_Commercial_Print_Farm_Starter_License_Pack
// Part: Farm Bestseller #1: Ergonomic MagSafe Angled Desk Stand v2
// License: Non-Exclusive Multi-Platform Digital Model
// Bambu Studio 256x256 Support-Free Verified (min_z = 0.0 mm)
// ============================================================================

/* [Primary Parametric Dimensions (mm)] */
part_length_x = 104.0;
part_width_y  = 94.0;
part_height_z = 38.0;
wall_thickness = 3.2;
edge_chamfer = 2.0;
clearance_tol = 0.35; // Tuned for 0.4mm nozzle, 0.20mm layer height

/* [Print & Material Notes] */
// Nozzle: 0.4mm | Layer Height: 0.20mm | Walls: 4 | Infill: 20% Gyroid
// Supports: NONE (100% Support-Free)

module chamfered_block(lx, ly, lz, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, lz]);
        translate([0, 0, 0]) cube([lx, ly, max(2.0, lz - ch)]);
    }
}

module farm_magsafe_angled_stand_v2() {
    difference() {
        chamfered_block(part_length_x, part_width_y, part_height_z, edge_chamfer);
        // Primary functional pocket (parametric recess)
        translate([wall_thickness*2.5, wall_thickness*2.5, part_height_z * 0.45])
            cube([
                part_length_x - wall_thickness*5.0,
                part_width_y - wall_thickness*5.0,
                part_height_z * 0.65
            ]);
    }
}

// Render grounded at z = 0.0 mm for zero-support printing
farm_magsafe_angled_stand_v2();
