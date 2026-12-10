// MW32: Parametric Under-Desk Laptop & Tablet Vertical Mount Kit
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm (Print on side, 0 supports!)
slot_h = 25.0; wall = 8.5; depth = 46.0;
module underdesk_c_bracket(arm_len=112.0, flange_len=130.0, slot=25.0, d=46.0) {
    linear_extrude(height=d)
        polygon([
            [0,0],[arm_len,0],[arm_len,18],[arm_len-10,18],[arm_len-10,9],
            [14,9],[10,13],[10,9+slot-4],[14,9+slot],
            [flange_len,9+slot],[flange_len,9+slot+8],[0,9+slot+8]
        ]);
}
underdesk_c_bracket();
