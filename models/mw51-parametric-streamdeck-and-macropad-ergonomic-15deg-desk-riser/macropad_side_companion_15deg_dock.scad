// MW51 Part 2: Companion MacroPad 15-Degree Side Dock
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 96.0; ly = 108.0; h_front = 14.0; h_back = 44.0;
module mw51_macropad_dock() {
    difference() {
        polyhedron(
            points=[[0,0,0],[lx,0,0],[lx,ly,0],[0,ly,0],[0,0,h_front],[lx,0,h_front],[lx,ly,h_back],[0,ly,h_back]],
            faces=[[0,3,2,1],[4,5,6,7],[0,1,5,4],[2,3,7,6],[1,2,6,5],[3,0,4,7]]
        );
        translate([38.0, 82.0, 10.0]) cube([20.0, 28.0, 38.0]);
    }
}
mw51_macropad_dock();
