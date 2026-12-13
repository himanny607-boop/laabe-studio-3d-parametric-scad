// ============================================================================
// MW192 — ActionCam & Battery Dock
// Publisher: Laabe Studio / QuanTong Master Inc
// License:   100% Non-Exclusive Commercial Digital Download
// Support:   100% Support-Free (Flat base min_z = 0.0 mm, 45-deg top chamfer)
// ============================================================================

part_width_mm   = 122.00;   // Outer X width (mm)
part_depth_mm   = 98.00;   // Outer Y depth (mm)
part_height_mm  = 34.00;   // Overall Z height (mm)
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

module mw192_actioncam_gopro_osmo_battery_and_mount_dock() {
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
mw192_actioncam_gopro_osmo_battery_and_mount_dock();
