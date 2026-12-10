// ============================================================================
// Model 01: Modular Dual-Phone Tilted Desk Dock with Cable Routing Channels
// 模型 01：带走线槽的模块化双手机倾斜桌面支架（免支撑一体打印）
// Designer: Laabe Studio (QuanTong Master Inc)
// License: Standard Digital File License / MakerWorld Parametric Ready
// Print Orientation: Lay flat on base (bottom face Z=0), ZERO supports needed.
// ============================================================================

/* [Phone Slot Dimensions / 手机槽位尺寸 (mm)] */
// Width of each phone bay / 单个手机位宽度
bay_width = 84; // [68:1:105]
// Thickness of phone with case / 含保护壳手机厚度
phone_thickness = 14.5; // [10:0.5:22]
// Gap between the two phone bays / 双手机中间隔断厚度
center_divider = 8; // [5:1:16]
// Viewing tilt angle from horizontal / 屏幕倾斜观赏角度（度）
tilt_angle = 65; // [55:1:75]

/* [Dock Structure / 支架主体结构 (mm)] */
// Base thickness / 底座厚度
base_height = 14; // [10:1:22]
// Backrest support height / 背板支撑高度
backrest_height = 78; // [60:2:110]
// Backrest wall thickness / 背板壁厚
wall_thickness = 6; // [4:0.5:10]
// Front retention lip height / 前挡唇高度（防止滑落且不遮挡手势条）
front_lip_height = 13; // [10:1:20]
// Outer corner radius / 外轮廓圆角半径
corner_radius = 6; // [2:1:12]

/* [Cable Channel / 底部充电走线槽 (mm)] */
// Charging connector cutout width / 充电插头预留宽度
cable_head_width = 16; // [12:1:24]
// Under-base cable channel width / 底座穿线槽宽度
cable_slot_width = 7.5; // [5:0.5:12]
// Under-base cable channel height / 底座穿线槽高度
cable_slot_height = 7.0; // [5:0.5:10]

/* [Hidden / 内部精度参数] */
$fn = 48;
eps = 0.2;

// Derived total dimensions
total_width = bay_width * 2 + center_divider + wall_thickness * 2;
base_depth = 74;
lip_thickness = 5;
slot_y_start = 14;

module rounded_plate(w, d, h, r) {
    hull() {
        for (x = [r, w - r]) {
            for (y = [r, d - r]) {
                translate([x, y, 0])
                    cylinder(r = r, h = h);
            }
        }
    }
}

module dual_phone_dock() {
    difference() {
        union() {
            // 1. Solid weighted base plate / 加厚稳固底座
            rounded_plate(total_width, base_depth, base_height, corner_radius);

            // 2. Front retention lip (with chamfered top) / 前挡边唇口
            translate([0, 0, base_height - eps])
                rounded_plate(total_width, lip_thickness + 4, front_lip_height + eps, min(corner_radius, 4));

            // 3. Tilted backrest + side & center reinforcement ribs / 倾斜背板与加强筋
            // Positioned behind phone cradle so phone rests naturally at tilt_angle
            back_y = lip_thickness + phone_thickness + 6;
            translate([0, back_y, base_height - 2]) {
                // Main tilted backrest slab
                rotate([-(90 - tilt_angle), 0, 0]) {
                    hull() {
                        translate([corner_radius, 0, 0])
                            cube([total_width - corner_radius * 2, wall_thickness, backrest_height]);
                        translate([corner_radius, wall_thickness / 2, backrest_height - corner_radius])
                            rotate([90, 0, 0])
                                cylinder(r = corner_radius, h = wall_thickness, center = true);
                        translate([total_width - corner_radius, wall_thickness / 2, backrest_height - corner_radius])
                            rotate([90, 0, 0])
                                cylinder(r = corner_radius, h = wall_thickness, center = true);
                        translate([0, 0, 0])
                            cube([total_width, wall_thickness, backrest_height - corner_radius]);
                    }
                }
            }

            // 4. Triangular rear buttress ribs (3 ribs: left, center, right) — 45 deg printable, no supports
            rib_positions = [
                wall_thickness / 2,
                total_width / 2,
                total_width - wall_thickness / 2
            ];
            for (rx = rib_positions) {
                translate([rx - wall_thickness / 2, back_y + 2, base_height - eps]) {
                    hull() {
                        cube([wall_thickness, base_depth - back_y - 4, 2]);
                        translate([0, 12, 34])
                            cube([wall_thickness, 6, 2]);
                    }
                }
            }

            // 5. Center bay divider fin / 中央双机防碰隔片
            translate([(total_width - center_divider) / 2, lip_thickness + 2, base_height - eps])
                cube([center_divider, phone_thickness + 8, front_lip_height + 6]);
        }

        // === SUBTRACTIONS / 走线与减重镂空 ===

        // A. Dual vertical charging cable cutouts through base & front lip
        bay_centers = [
            wall_thickness + bay_width / 2,
            wall_thickness + bay_width + center_divider + bay_width / 2
        ];

        for (cx = bay_centers) {
            // Vertical drop cutout for USB-C / Lightning connector head
            translate([cx - cable_head_width / 2, lip_thickness - eps, -eps])
                cube([cable_head_width, phone_thickness + 10, base_height + front_lip_height + 4]);

            // Rear exit cable routing channel underneath base (bridges cleanly without supports)
            translate([cx - cable_slot_width / 2, lip_thickness, -eps])
                cube([cable_slot_width, base_depth - lip_thickness + eps * 2, cable_slot_height + eps]);

            // Front gesture-bar finger relief notch / 前部滑动解锁手指豁口
            translate([cx - 18, -eps, base_height + 4])
                cube([36, lip_thickness + 6, front_lip_height + 4]);

            // Decorative & ventilation backrest window / 背板散热镂空窗
            back_y = lip_thickness + phone_thickness + 6;
            translate([cx - 14, back_y - 8, base_height + 24])
                rotate([-(90 - tilt_angle), 0, 0])
                    cube([28, wall_thickness + 20, backrest_height * 0.42]);
        }

        // B. Clean flat bottom trim (ensures Z=0 bed adhesion after any angled protrusion)
        translate([-10, -10, -25])
            cube([total_width + 20, base_depth + 40, 25]);
    }
}

// Render model centered on X/Y build plate
translate([-total_width / 2, -base_depth / 2, 0])
    dual_phone_dock();
