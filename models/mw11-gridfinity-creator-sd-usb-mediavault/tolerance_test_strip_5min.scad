// ============================================================================
// MW11 Plate 2: 5-Minute SD / MicroSD / USB-C Slot Tolerance Test Strip
// Brand: Laabe Studio (QuanTong Master Inc)
// Print time: ~5 min | Filament: ~4.5g | Layer height: 0.20mm
// ============================================================================

module media_slot_tolerance_strip() {
    difference() {
        cube([72.0, 24.0, 9.0]);
        // 3x MicroSD slots: tight (11.6), nominal (12.0), loose (12.5)
        translate([4.0,  4.0, 2.0]) cube([11.6, 1.6, 8.0]);
        translate([19.0, 4.0, 2.0]) cube([12.0, 1.6, 8.0]);
        translate([34.5, 4.0, 2.0]) cube([12.5, 1.6, 8.0]);
        // 2x SD slots: nominal (27.0) & wide (29.5)
        translate([4.0,  9.0, 2.0]) cube([27.0, 2.8, 8.0]);
        translate([34.5, 9.0, 2.0]) cube([29.5, 2.8, 8.0]);
        // 2x USB-C slots: snug (12.0) & standard (13.5)
        translate([19.0, 15.0, 2.0]) cube([12.0, 6.6, 8.0]);
        translate([50.5, 15.0, 2.0]) cube([13.5, 6.6, 8.0]);
    }
}

media_slot_tolerance_strip();
