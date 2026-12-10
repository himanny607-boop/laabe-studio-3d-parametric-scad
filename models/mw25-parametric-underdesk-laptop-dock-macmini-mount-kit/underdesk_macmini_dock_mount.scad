// MW25: Parametric Under-Desk Laptop Dock & Mac Mini Airflow Mount Kit
// Author: Laabe Studio (QuanTong Master Inc) | Print 2x Symmetric Brackets

bracket_len = 145.0;
bracket_w = 62.0;
bracket_h = 54.0;     // Fits Mac Mini M4 / Thunderbolt 4 Docks (up to 37mm body height)
wall_t = 10.0;
top_flange_w = 34.0;
top_flange_t = 8.0;
cradle_t = 9.0;
front_lip_h = 15.0;
front_lip_t = 8.0;

module symmetric_underdesk_bracket() {
    linear_extrude(height = bracket_len)
        polygon(points = [
            [0, 0],
            [bracket_w, 0],
            [bracket_w, front_lip_h],
            [bracket_w - front_lip_t, front_lip_h],
            [bracket_w - front_lip_t, cradle_t],
            [wall_t, cradle_t],
            [wall_t, bracket_h - top_flange_t],
            [top_flange_w, bracket_h - top_flange_t],
            [top_flange_w, bracket_h],
            [0, bracket_h]
        ]);
}

rotate([90, 0, 0]) symmetric_underdesk_bracket();
