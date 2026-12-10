// MW64 Part 2: Bergeon 6767 Spring-Bar Tool & Loupe Insert Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 78.0; ly = 78.0; h = 18.0; tol = 0.2;
module mw64_springbar_loupe_tray() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 10.0, 7.0]) cube([62.0, 11.0, 13.0]);
        translate([8.0, 27.0, 7.0]) cube([62.0, 11.0, 13.0]);
        translate([26.0, 57.5, 6.0]) cylinder(h=14.0, r=12.0, $fn=48);
        translate([48.0, 45.0, 8.0]) cube([22.0, 25.0, 12.0]);
    }
}
mw64_springbar_loupe_tray();
