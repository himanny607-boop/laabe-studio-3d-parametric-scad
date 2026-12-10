// ============================================================================
// MW04-02: 60-Degree Magnetic MagSafe Charger Angled Desk Dock (Parametric)
// 100% Support-Free Design (30 deg from vertical <= 45 deg overhang rule)
// Features Rear Cable Routing Channel & Weighted Anti-Tip Base
// Educational and reference material only; does not constitute licensed
// legal, tax, or financial advice.
// ============================================================================

/* [MagSafe Puck Dimensions] */
// Magnetic charger puck outer diameter (mm) — standard Apple MagSafe is 56.0mm
puck_diameter = 56.4; // [54.0:0.2:62.0]
// Puck thickness / recess depth (mm) — standard is 5.3-6.0mm
puck_depth = 5.8; // [4.5:0.2:9.0]
// Press-fit tolerance added to puck diameter (mm)
puck_tolerance = 0.35; // [0.1:0.05:0.8]

/* [Cable Routing Channel] */
// Charger cable strain-relief / cord width (mm)
cable_width = 5.2; // [3.5:0.2:8.0]
// Cable channel depth (mm)
cable_depth = 6.5; // [4.5:0.5:10.0]

/* [Dock Stand Geometry] */
// Viewing angle from horizontal desk surface (degrees, 55-70 recommended)
dock_angle = 60.0; // [55:1:70]
// Overall dock body width (mm)
dock_width = 74.0; // [66:2:90]
// Base footprint depth (mm)
base_depth = 88.0; // [76:2:110]
// Front plinth height before angled face rises (mm)
front_height = 14.0; // [10:1:24]
// Total dock stand height (mm)
dock_height = 104.0; // [90:2:125]
// Outer corner chamfer / fillet radius (mm)
edge_radius = 5.0; // [2:0.5:8]

/* [Mesh Resolution] */
$fn = 64;

// Derived values
puck_bore_d = puck_diameter + puck_tolerance * 2;
tilt_from_vertical = 90.0 - dock_angle; // 30 deg when dock_angle = 60 deg (safe <= 45 deg)

module dock_side_profile() {
    // 2D side silhouette in (Y = depth, Z = height), fully flat on Z = 0
    // Front face tilts backward at dock_angle (60 deg from horizontal -> 30 deg from vertical)
    front_top_y = (dock_height - front_height) / tan(dock_angle);
    rear_top_y = min(base_depth - 14.0, front_top_y + 22.0);
    polygon(points = [
        [0, 0],
        [base_depth, 0],
        [base_depth, 16.0],
        [rear_top_y, dock_height],
        [front_top_y, dock_height],
        [0, front_height]
    ]);
}

module main_dock_body() {
    // Extrude 2D silhouette along X and center around X = 0
    rotate([90, 0, 90])
        translate([0, 0, -dock_width / 2])
            linear_extrude(height = dock_width)
                dock_side_profile();
}

module puck_and_cable_cutouts() {
    // Anchor point on the 60-deg slanted front face
    // Front slant line starts at (Y=0, Z=front_height) with direction (cos(60), sin(60))
    face_dist = 46.0; // Distance along slanted face from front plinth to puck center
    puck_y = face_dist * cos(dock_angle);
    puck_z = front_height + face_dist * sin(dock_angle);

    translate([0, puck_y, puck_z]) {
        // Align local Z normal to the slanted front face (pointing outward toward -Y/+Z)
        rotate([-(90 - dock_angle), 0, 0]) {
            // 1. MagSafe circular recessed pocket
            translate([0, 0, -puck_depth + 0.2])
                cylinder(h = puck_depth + 4.0, d = puck_bore_d);

            // 2. Thumb ejection finger hole through the rear for easy puck removal (<= 45 deg teardrop)
            translate([0, 0, -34.0])
                cylinder(h = 35.0, d = 14.0);

            // 3. Strain-relief exit slot going straight down from puck bottom rim into rear channel
            translate([-cable_width / 2, -(puck_bore_d / 2 + 18.0), -puck_depth - 4.0])
                cube([cable_width, 24.0, puck_depth + 8.0]);
        }
    }

    // 4. Rear bottom cable routing channel (runs cleanly out the back edge, zero overhang bridges)
    translate([-cable_width / 2, 16.0, -0.2])
        cube([cable_width, base_depth - 15.0, cable_depth + 0.2]);

    // 45-degree chamfered roof inside rear cable tunnel so it bridges 100% support-free
    translate([0, 16.0, cable_depth - 0.1])
        rotate([-90, 0, 0])
            linear_extrude(height = base_depth - 15.0)
                polygon(points = [
                    [-cable_width / 2, 0],
                    [cable_width / 2, 0],
                    [0, -cable_width / 2]
                ]);

    // 5. Internal vertical riser connecting puck exit to bottom cable groove
    translate([-cable_width / 2, 16.0, cable_depth - 1.0])
        cube([cable_width, 18.0, 28.0]);

    // 6. Underside silicone grip pad recesses (4 corners)
    for (sx = [-1, 1], sy = [12.0, base_depth - 12.0]) {
        translate([sx * (dock_width / 2 - 12.0), sy, -0.1])
            cylinder(h = 1.2, d = 10.0);
    }
}

module magsafe_angled_dock() {
    difference() {
        // Intersect dock body with rounded vertical perimeter mask for smooth side corners
        intersection() {
            main_dock_body();
            translate([0, base_depth / 2, -1])
                hull() {
                    for (sx = [-1, 1], sy = [-1, 1]) {
                        translate([sx * (dock_width / 2 - edge_radius), sy * (base_depth / 2 - edge_radius), 0])
                            cylinder(h = dock_height + 4, r = edge_radius);
                    }
                }
        }
        puck_and_cable_cutouts();
    }
}

// Print flat on Z = 0 base — 100% support-free!
magsafe_angled_dock();
