// MW41 Part 1: Gridfinity 4x3 Mechanical Keyboard Switch Lubing Station Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
grid_x = 4; grid_y = 3; pitch = 42.0; total_h = 24.0;
socket_size = 14.6; socket_depth = 12.5; vial_dia = 29.0;
module mw41_switch_lubing_base() {
    difference() {
        cube([grid_x*pitch, grid_y*pitch, total_h]);
        for (r=[0:3], c=[0:4])
            translate([10+c*21, 12+r*26, total_h-socket_depth]) cube([socket_size, socket_size, socket_depth+1]);
        translate([141, 94, total_h-13.5]) cylinder(d=vial_dia, h=15, $fn=48);
        translate([122, 12, total_h-11.5]) cube([37, 54, 13]);
    }
}
mw41_switch_lubing_base();
