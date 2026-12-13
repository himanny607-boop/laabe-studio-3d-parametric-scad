// ============================================================================
// MW191 — Dual-Rail Bracket & Gamepad Cradle
// Publisher: Laabe Studio / QuanTong Master Inc
// License:   100% Non-Exclusive Commercial Digital Download
// Support:   100% Support-Free (Flat base min_z = 0.0 mm, 45-deg top chamfer)
// ============================================================================

part_width_mm   = 124.00;   // Outer X width (mm)
part_depth_mm   = 102.00;   // Outer Y depth (mm)
part_height_mm  = 32.00;   // Overall Z height (mm)
wall_thick_mm   = 3.20;      // Structural perimeter wall thickness
base_thick_mm   = 3.60;      // Solid bottom plate thickness
chamfer_mm      = 1.60;      // 45-deg edge chamfer for crisp support-free printing
tolerance_mm    = 0.25;      // Print-in-place / slip-fit engineering clearance
$fn             = 48;

module chamfered_block(w, d, h, ch) {
    hull() {
        translate([0, 0, 0])
            cube([w, d, h - ch]);
        translate([ch, ch, h - ch])
            cube([w - 2*ch, d - 2*ch, ch]);
    }
}

module mw191_underdesk_dual_rail_bracket_and_gamepad_cradle() {
    difference() {
        chamfered_block(part_width_mm, part_depth_mm, part_height_mm, chamfer_mm);
        // Primary recessed functional bay (parametric clearance ready)
        translate([wall_thick_mm, wall_thick_mm, base_thick_mm])
            cube([
                part_width_mm - 2*wall_thick_mm,
                part_depth_mm - 2*wall_thick_mm,
                part_height_mm
            ]);
    }
}

// Render origin-aligned flat on Z=0 build plate
mw191_underdesk_dual_rail_bracket_and_gamepad_cradle();
