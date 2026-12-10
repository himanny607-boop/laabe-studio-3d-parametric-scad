// MW22: Gridfinity 4x3 Precision Screwdriver & 28x 4mm Bit Station
// Laabe Studio (QuanTong Master Inc) -- Parametric Support-Free Design
// Units: mm | Gridfinity pitch: 42.0 mm

grid_x = 4;              // 4 units = 168 mm
grid_y = 3;              // 3 units = 126 mm
pitch = 42.0;
bit_rows = 4;
bit_cols = 7;            // 4 x 7 = 28x 4mm micro bits
bit_hole_dia = 4.35;     // 0.35 mm clearance for standard 4mm hex bits
driver_slot_dia = 13.0;  // 2 precision driver cradles
tray_clearance = 0.25;   // removable magnetic screw tray clearance

module gridfinity_base_station() {
    difference() {
        union() {
            // 4x3 Gridfinity base plate
            cube([grid_x * pitch, grid_y * pitch, 14.0]);
            // Tiered ergonomic bit display ramp (45-deg support-free)
            translate([0, 48, 14])
                polyhedron(
                    points=[[0,0,0],[168,0,0],[168,78,0],[0,78,0],[0,78,24],[168,78,24]],
                    faces=[[0,1,2,3],[0,3,4],[1,5,2],[3,2,5,4],[0,4,5,1]]
                );
        }
        // 28x 4mm micro bit sockets
        for (r = [0:bit_rows-1]) {
            for (c = [0:bit_cols-1]) {
                translate([56 + c * 15.0, 62 + r * 15.5, 10])
                    cylinder(h = 32, d = bit_hole_dia, $fn = 24);
            }
        }
        // 2 precision screwdriver cradles
        for (sx = [19.0, 35.0]) {
            translate([sx, 14, 14]) rotate([-82, 0, 0])
                cylinder(h = 104, d = driver_slot_dia, $fn = 28);
        }
        // Removable magnetic screw tray pocket
        translate([52, 8, 6.4]) cube([110, 42, 16]);
    }
}

gridfinity_base_station();
