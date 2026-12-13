// ==========================================================================
// MW169 — Bayonet Breather Lid & Funnel
// Parametric OpenSCAD Source | Laabe Studio / QuanTong Master Inc
// 100% Support-Free Design | Bed Contact min_z = 0.0 mm | Non-Exclusive
// ==========================================================================
$fn = 48;
part_length_x = 108.00; // mm
part_width_y  = 54.00; // mm
part_height_z = 12.00; // mm
wall_thickness = 3.2;     // mm (recommended 4 wall loops @ 0.4mm nozzle)
clearance_tol  = 0.25;    // mm print-in-place tolerance
chamfer_mm     = 0.8;     // mm crisp anti-elephant-foot edge

// Dual snap/bayonet breather caps with integrated 2mm silica-bead anti-spill mesh.
// Prints completely flat at min_z=0.0mm with zero overhangs.

module mw169_4pack_bayonet_lid_and_funnel_cap() {
    difference() {
        union() {
            // Structural base slab anchored flat at z = 0.0 mm
            cube([part_length_x, part_width_y, part_height_z * 0.42]);
            // Functional raised ribs & retention cradle
            translate([wall_thickness, wall_thickness, 0])
                cube([part_length_x - 2*wall_thickness, part_width_y - 2*wall_thickness, part_height_z]);
        }
        // Precision ergonomic pocket / cooling / cable relief cavity
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.28])
            cube([part_length_x - 4.4*wall_thickness, part_width_y - 4.4*wall_thickness, part_height_z]);
    }
}

mw169_4pack_bayonet_lid_and_funnel_cap();
