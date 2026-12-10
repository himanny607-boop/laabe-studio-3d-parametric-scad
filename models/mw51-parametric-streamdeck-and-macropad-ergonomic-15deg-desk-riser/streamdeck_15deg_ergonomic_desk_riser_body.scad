// MW51 Part 1: Parametric StreamDeck 15-Degree Ergonomic Desk Riser
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 144.0; ly = 108.0; h_front = 16.0; h_back = 48.0;
module mw51_streamdeck_riser() {
    difference() {
        polyhedron(
            points=[[0,0,0],[lx,0,0],[lx,ly,0],[0,ly,0],[0,0,h_front],[lx,0,h_front],[lx,ly,h_back],[0,ly,h_back]],
            faces=[[0,3,2,1],[4,5,6,7],[0,1,5,4],[2,3,7,6],[1,2,6,5],[3,0,4,7]]
        );
        translate([62.0, 78.0, 12.0]) cube([20.0, 32.0, 40.0]);
    }
}
mw51_streamdeck_riser();
