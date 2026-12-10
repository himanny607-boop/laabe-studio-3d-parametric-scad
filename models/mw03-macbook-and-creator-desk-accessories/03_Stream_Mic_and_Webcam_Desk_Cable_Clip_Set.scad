// ============================================================================
// Laabe Studio — MW03 Model 03: Stream Mic & Webcam Desk Cable Clip Set (4-Pack)
// 4 Distinct Cable Bore Diameters (3.5mm, 4.5mm, 5.8mm, 7.0mm) — Fully Parametric
// 100% Support-Free (Flat on Z=0, beveled flex jaws, VHB tape base recess)
// ============================================================================

/* [Print Plate Layout] */
// Print all 4 graduated sizes together or a single customized clip
layout_mode = "set_of_4"; // [set_of_4, single_custom]
// Spacing between clips when printing the 4-pack plate (mm)
plate_spacing = 26.0; // [22.0:1.0:36.0]

/* [4-Pack Graduated Cable Diameters (mm)] */
// Clip 1: Thin USB / lavalier / audio cable (mm)
dia_clip_1 = 3.5; // [2.8:0.1:4.5]
// Clip 2: Standard USB-C webcam / keyboard cable (mm)
dia_clip_2 = 4.5; // [3.8:0.1:5.5]
// Clip 3: Braided USB-C 100W / stream mic USB cable (mm)
dia_clip_3 = 5.8; // [5.0:0.1:6.8]
// Clip 4: Heavy XLR microphone / HDMI / AC power lead (mm)
dia_clip_4 = 7.0; // [6.2:0.1:8.5]

/* [Single Custom Clip Diameter] */
// Used only when layout_mode == "single_custom"
custom_cable_dia = 5.0; // [3.0:0.2:9.0]

/* [Clip Body Geometry] */
// Clip footprint length along desk surface (mm)
clip_base_length = 22.0; // [18.0:1.0:30.0]
// Clip depth along the cable axis (mm)
clip_depth = 18.0; // [14.0:1.0:28.0]
// Outer wall thickness of flexible retaining jaws (mm)
jaw_wall = 3.2; // [2.4:0.2:4.5]
// Top snap-in mouth opening ratio relative to cable diameter (0.68 = firm snap hold)
mouth_ratio = 0.68; // [0.58:0.02:0.82]

/* [Anti-Slip VHB Adhesive Recess] */
// Enable recessed bottom pocket for 1mm 3M VHB / nano-gel double-sided tape
enable_tape_recess = true;
// Tape recess depth (mm)
tape_recess_depth = 0.6; // [0.4:0.1:1.2]

/* [Resolution] */
$fn = 64;

module single_cable_clip(cable_dia) {
    // Built in 2D cross-section (XY) and extruded along Z = clip_depth
    // Prints on its side (Z = 0..clip_depth) -> ZERO supports, maximum jaw flex durability!
    r_bore = cable_dia / 2;
    base_h = 4.2;
    bore_cy = base_h + r_bore + 1.2;
    outer_r = r_bore + jaw_wall;
    body_w = max(clip_base_length, outer_r * 2 + 4.0);
    mouth_half = (cable_dia * mouth_ratio) / 2;
    top_y = bore_cy + outer_r + 1.2;

    difference() {
        // Main extruded silhouette resting on Z = 0
        linear_extrude(height = clip_depth, convexity = 6) {
            difference() {
                union() {
                    // Wide stable desk-contact pedestal with tapered 45-deg shoulders
                    hull() {
                        translate([-body_w/2 + 1.2, 1.2]) circle(r = 1.2);
                        translate([ body_w/2 - 1.2, 1.2]) circle(r = 1.2);
                        translate([-outer_r + 1.5, bore_cy]) circle(r = 1.5);
                        translate([ outer_r - 1.5, bore_cy]) circle(r = 1.5);
                    }
                    // Rounded flexible C-jaws wrapping the cable bore
                    translate([0, bore_cy]) circle(r = outer_r);
                    // Flared top lead-in ears for easy one-finger push-in
                    hull() {
                        translate([-outer_r + 1.4, bore_cy + r_bore * 0.5]) circle(r = 1.4);
                        translate([-mouth_half - jaw_wall * 0.85, top_y - 1.2]) circle(r = 1.2);
                    }
                    hull() {
                        translate([ outer_r - 1.4, bore_cy + r_bore * 0.5]) circle(r = 1.4);
                        translate([ mouth_half + jaw_wall * 0.85, top_y - 1.2]) circle(r = 1.2);
                    }
                }

                // Circular cable tunnel
                translate([0, bore_cy]) circle(r = r_bore);

                // Tapered snap-in V-mouth entry slot (45-deg flare for effortless cable insertion)
                polygon(points = [
                    [-mouth_half, bore_cy],
                    [ mouth_half, bore_cy],
                    [ mouth_half, bore_cy + r_bore + 0.6],
                    [ mouth_half + 2.6, top_y + 2.0],
                    [-mouth_half - 2.6, top_y + 2.0],
                    [-mouth_half, bore_cy + r_bore + 0.6]
                ]);

                // Optional subtle underside VHB adhesive pad recess (y = 0 is bottom contact face)
                if (enable_tape_recess) {
                    recess_w = body_w - 4.4;
                    translate([-recess_w/2, -0.1])
                        square([recess_w, tape_recess_depth + 0.1]);
                }
            }
        }

        // Tactile size-index dots recessed on the front face (Z = clip_depth) so sizes are distinguishable
        dot_count = (cable_dia < 4.0) ? 1 : ((cable_dia < 5.2) ? 2 : ((cable_dia < 6.4) ? 3 : 4));
        dot_span = (dot_count - 1) * 3.0;
        for (i = [0 : dot_count - 1]) {
            translate([-dot_span/2 + i * 3.0, 2.2, clip_depth - 0.7])
                cylinder(h = 1.0, d = 1.6);
        }
    }
}

module render_plate() {
    if (layout_mode == "single_custom") {
        single_cable_clip(custom_cable_dia);
    } else {
        dias = [dia_clip_1, dia_clip_2, dia_clip_3, dia_clip_4];
        for (i = [0 : 3]) {
            translate([(i - 1.5) * plate_spacing, 0, 0])
                single_cable_clip(dias[i]);
        }
    }
}

render_plate();
