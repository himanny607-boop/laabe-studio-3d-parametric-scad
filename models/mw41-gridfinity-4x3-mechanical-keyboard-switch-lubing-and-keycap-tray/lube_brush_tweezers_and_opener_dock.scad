// MW41 Part 3: Gridfinity 4x1 Lube Brush, Tweezers & MX Opener Dock
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 168.0; d = 42.0; h = 26.0;
module mw41_tool_dock() {
    difference() {
        cube([w, d, h]);
        translate([8, 7, 12]) cube([88, 11, 16]);
        translate([8, 23, 12]) cube([88, 12, 16]);
        translate([104, 7, 10]) cube([28, 28, 18]);
        translate([150, 21, 11]) cylinder(d=25, h=16, $fn=48);
    }
}
mw41_tool_dock();
