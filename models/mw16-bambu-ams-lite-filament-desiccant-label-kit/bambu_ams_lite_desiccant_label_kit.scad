// MW16 Parametric Bambu AMS / AMS Lite Filament Desiccant Box & Snap Material Label Clip
// Brand: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/tools/
// 100% Zero-Support FDM Engineered | MakerWorld Parametric Model Maker Ready

/* [Export Mode] */
part = "all"; // ["box", "clip", "all"]

/* [Desiccant Box Dimensions (mm)] */
box_width = 112.0;
box_depth = 66.0;
box_height = 38.0;
wall_thickness = 3.2;
airflow_rib_pitch = 5.5;

/* [Hygrometer & Snap Label Slot (mm)] */
hygrometer_w = 46.0;
hygrometer_d = 11.0;
label_clearance = 0.20; // Calibrate using tolerance_test_strip_5min.stl (0.15 / 0.20 / 0.25)

/* [Snap Material Label Clip Dimensions (mm)] */
clip_width = 54.0;
clip_depth = 24.0;
clip_height = 10.0;

$fn = 48;

module rounded_box(w, d, h, r=4.0) {
    hull() {
        for (px = [r, w - r], py = [r, d - r])
            translate([px, py, 0]) cylinder(r=r, h=h);
    }
}

module desiccant_box() {
    difference() {
        rounded_box(box_width, box_depth, box_height, 5.0);
        // Left desiccant chamber
        translate([6, 18, 4.2]) cube([46, 42, box_height]);
        // Right desiccant chamber
        translate([60, 18, 4.2]) cube([46, 42, box_height]);
        // Front hygrometer pocket
        translate([12, 3.5, 12.0]) cube([hygrometer_w, hygrometer_d, box_height]);
        // Front snap-on material label rail bay
        translate([64, 3.5, 16.0]) cube([40, 11.0, box_height]);
    }
    // Anti-spill desiccant ventilation ribs
    for (x = [8 : airflow_rib_pitch : 50])
        translate([x, 18, 4.2]) cube([1.4, 42, 2.2]);
    for (x = [62 : airflow_rib_pitch : 104])
        translate([x, 18, 4.2]) cube([1.4, 42, 2.2]);
    // Label locking ridge
    translate([64, 7.6, 16.0]) cube([40, 2.8, 2.5]);
}

module snap_label_clip() {
    difference() {
        rounded_box(clip_width, clip_depth, clip_height, 2.5);
        // Label card recessed window
        translate([8, 4.5, 5.4]) cube([38, 15, 6]);
        // Bottom locking rail groove with tolerance
        translate([10, 9.0 - label_clearance, -0.1])
            cube([34, 6.0 + 2 * label_clearance, 2.7]);
    }
}

if (part == "box") {
    desiccant_box();
} else if (part == "clip") {
    snap_label_clip();
} else {
    desiccant_box();
    translate([0, -clip_depth - 12, 0]) snap_label_clip();
}
