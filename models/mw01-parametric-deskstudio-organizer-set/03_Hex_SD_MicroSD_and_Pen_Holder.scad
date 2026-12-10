// ============================================================================
// Model 03: Hexagonal SD / MicroSD Card & Fountain Pen Desk Organizer
// 模型 03：六边形 SD / MicroSD 存储卡与银钢笔桌面收纳座（阶梯式工业风）
// Designer: Laabe Studio (QuanTong Master Inc)
// Print Orientation: Base flat on build plate (Z=0), ZERO supports needed.
// ============================================================================

/* [Hexagon Overall Size / 六边形主体尺寸 (mm)] */
// Outer circumradius of main hex body / 外六边形外接圆半径
hex_outer_radius = 48; // [38:1:65]
// Lower card deck height / 下层存储卡区高度
card_deck_height = 24; // [18:1:32]
// Upper pen turret height / 上层钢笔筒高度
pen_turret_height = 84; // [65:2:110]
// Base floor thickness / 底部配重实心层厚
base_floor = 5.0; // [3.0:0.5:10.0]

/* [Pen & Stylus Sockets / 钢笔与触控笔孔位 (mm)] */
// Main pen bore diameter (fits silver fountain pens & Apple Pencil) / 主笔孔内径
pen_hole_diameter = 15.5; // [12.0:0.5:20.0]
// Number of pen sockets in turret (3 triangular cluster) / 笔孔数量
pen_socket_count = 3; // [1:1:3]
// Radial offset of pen sockets from turret center / 笔孔分布半径
pen_cluster_radius = 12.0; // [8.0:0.5:18.0]

/* [Card Slot Tolerances / 存储卡槽公差 (mm)] */
// Full-size SD card slot width (24mm card + clearance) / SD 卡槽宽度
sd_width = 25.0; // [24.4:0.2:26.0]
// Full-size SD card slot thickness (2.1mm card + clearance) / SD 卡槽厚度
sd_thickness = 2.8; // [2.4:0.1:3.6]
// SD slot depth / SD 卡槽插深
sd_depth = 15.0; // [12.0:1.0:20.0]

// MicroSD (TF) card slot width (11mm card + clearance) / MicroSD 卡槽宽度
microsd_width = 12.0; // [11.4:0.2:13.0]
// MicroSD card slot thickness (1.0mm card + clearance) / MicroSD 卡槽厚度
microsd_thickness = 1.7; // [1.4:0.1:2.4]
// MicroSD slot depth / MicroSD 卡槽插深
microsd_depth = 10.5; // [8.0:0.5:14.0]

/* [Hidden / 渲染精度] */
$fn = 64;
eps = 0.2;

turret_radius = hex_outer_radius * 0.56;
turret_offset_y = 12; // Shift pen turret toward rear so front terrace holds SD/MicroSD cards cleanly

module hex_prism(radius, height, chamfer = 1.5) {
    // Chamfered 6-sided prism ($fn = 6) for crisp industrial edges
    hull() {
        translate([0, 0, chamfer])
            cylinder(r = radius, h = height - chamfer * 2, $fn = 6);
        cylinder(r = radius - chamfer, h = height, $fn = 6);
    }
}

module hex_sd_pen_organizer() {
    difference() {
        union() {
            // 1. Lower wide hexagonal terrace for SD / MicroSD cards / 宽大六角存储卡底座
            hex_prism(hex_outer_radius, card_deck_height, 1.4);

            // 2. Stepped rear hexagonal pen turret / 后置阶梯式钢笔六角塔柱
            translate([0, turret_offset_y, 0])
                hex_prism(turret_radius, pen_turret_height, 1.4);
        }

        // === SUBTRACTIONS / 笔孔与存储卡槽 ===

        // A. Pen sockets inside upper turret
        translate([0, turret_offset_y, base_floor]) {
            if (pen_socket_count == 1) {
                cylinder(d = pen_hole_diameter, h = pen_turret_height);
                // Top lead-in chamfer
                translate([0, 0, pen_turret_height - base_floor - 2.0])
                    cylinder(d1 = pen_hole_diameter, d2 = pen_hole_diameter + 2.4, h = 2.2);
            } else {
                for (i = [0 : pen_socket_count - 1]) {
                    ang = 90 + i * (360 / pen_socket_count);
                    px = pen_cluster_radius * cos(ang);
                    py = pen_cluster_radius * sin(ang);
                    translate([px, py, 0]) {
                        cylinder(d = pen_hole_diameter, h = pen_turret_height);
                        translate([0, 0, pen_turret_height - base_floor - 2.0])
                            cylinder(d1 = pen_hole_diameter, d2 = pen_hole_diameter + 2.2, h = 2.2);
                    }
                }
            }
        }

        // B. 3 Full-size SD card slots arranged neatly along front terrace
        sd_y_positions = [-19, -26, -33];
        for (sy = sd_y_positions) {
            translate([-sd_width / 2, sy - sd_thickness / 2, card_deck_height - sd_depth])
                cube([sd_width, sd_thickness, sd_depth + eps]);
            // Subtle top finger chamfer for easy insertion
            translate([0, sy, card_deck_height - 1.2])
                linear_extrude(height = 1.4, scale = [1.08, 1.6])
                    square([sd_width, sd_thickness], center = true);
        }

        // C. 6 MicroSD (TF) slots on left and right terraced wings (3 left + 3 right)
        for (side = [-1, 1]) {
            for (row = [0 : 2]) {
                mx = side * (turret_radius + 7.5);
                my = -14 + row * 9.5;
                translate([mx - microsd_width / 2, my - microsd_thickness / 2, card_deck_height - microsd_depth])
                    cube([microsd_width, microsd_thickness, microsd_depth + eps]);
            }
        }

        // D. Subtle bottom brand relief recess (optional weight-saving ring)
        translate([0, 0, -eps])
            cylinder(r = hex_outer_radius * 0.35, h = 1.0, $fn = 6);
    }
}

hex_sd_pen_organizer();
