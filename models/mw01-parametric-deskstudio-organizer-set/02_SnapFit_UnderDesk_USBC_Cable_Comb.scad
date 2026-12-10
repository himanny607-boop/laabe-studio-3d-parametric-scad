// ============================================================================
// Model 02: Snap-Fit 6-Slot Under-Desk USB-C Cable Comb (Support-Free)
// 模型 02：6 槽位免支撑桌下 USB-C 弹性理线梳（支持 3M 胶或木螺丝双固定）
// Designer: Laabe Studio (QuanTong Master Inc)
// Print Orientation: Print on its side OR flat back (Z=0), ZERO supports.
// ============================================================================

/* [Comb Capacity / 理线槽位参数 (mm)] */
// Number of cable slots / 线缆槽位数量
slot_count = 6; // [3:1:10]
// Cable diameter clearance / 线径通道直径（标准 USB-C 编织线约 4.5–5.5mm）
cable_diameter = 5.4; // [3.5:0.2:8.0]
// Snap-in mouth opening ratio / 弹性卡口开口宽度（略小于线径防脱落）
mouth_width = 4.2; // [2.8:0.2:6.5]
// Tooth thickness between slots / 相邻梳齿壁厚
tooth_width = 7.5; // [5.0:0.5:12.0]

/* [Body Dimensions / 主体结构尺寸 (mm)] */
// Comb extrusion height (depth along cable) / 理线梳纵向握持深度
comb_height = 24; // [16:2:36]
// Spine mounting backplate thickness / 背面安装底板厚度
spine_thickness = 5.5; // [4.0:0.5:9.0]
// Tooth projection length / 梳齿伸出长度
tooth_length = 21; // [16:1:30]
// Rounded tip radius / 梳齿圆角半径
tip_radius = 2.4; // [1.5:0.2:4.0]

/* [Mounting Options / 桌下固定方式 (mm)] */
// Include countersunk screw holes? (1=Yes, 0=3M tape flat back only)
include_screw_holes = 1; // [0, 1]
// Screw shaft diameter (M3.5 / #6 wood screw = 4.0mm) / 螺丝孔径
screw_diameter = 4.0; // [3.0:0.2:5.5]
// Screw countersink head diameter / 沉头直径
countersink_diameter = 7.8; // [6.0:0.2:10.0]

/* [Hidden / 精度] */
$fn = 48;
eps = 0.2;

pitch = cable_diameter + tooth_width;
total_length = slot_count * pitch + tooth_width;
total_depth = spine_thickness + tooth_length;

module cable_comb() {
    difference() {
        union() {
            // 1. Main mounting spine / 背面加固安装板
            hull() {
                translate([tip_radius, tip_radius, 0])
                    cylinder(r = tip_radius, h = comb_height);
                translate([total_length - tip_radius, tip_radius, 0])
                    cylinder(r = tip_radius, h = comb_height);
                translate([tip_radius, spine_thickness, 0])
                    cylinder(r = tip_radius, h = comb_height);
                translate([total_length - tip_radius, spine_thickness, 0])
                    cylinder(r = tip_radius, h = comb_height);
            }

            // 2. Comb teeth with gentle chamfered lead-in tips / 带引导倒角的梳齿
            for (i = [0 : slot_count]) {
                tx = i * pitch;
                hull() {
                    translate([tx, spine_thickness - 1, 0])
                        cube([tooth_width, 2, comb_height]);
                    translate([tx + tip_radius, total_depth - tip_radius, 0])
                        cylinder(r = tip_radius, h = comb_height);
                    translate([tx + tooth_width - tip_radius, total_depth - tip_radius, 0])
                        cylinder(r = tip_radius, h = comb_height);
                }
            }
        }

        // === SUBTRACTIONS / 卡口与沉头安装孔 ===

        // A. Keyhole snap-fit cable pockets (circular pocket + narrower snap mouth + flared funnel)
        for (i = [0 : slot_count - 1]) {
            cx = tooth_width + i * pitch + cable_diameter / 2;
            pocket_y = spine_thickness + cable_diameter / 2 + 2.5;

            // Inner circular cable cradle
            translate([cx, pocket_y, -eps])
                cylinder(d = cable_diameter, h = comb_height + eps * 2);

            // Narrow snap-retention neck
            translate([cx - mouth_width / 2, pocket_y, -eps])
                cube([mouth_width, total_depth - pocket_y + eps, comb_height + eps * 2]);

            // Flared 45-degree entry funnel for easy one-hand cable snap-in
            translate([cx, total_depth + 0.5, -eps])
                linear_extrude(height = comb_height + eps * 2)
                    polygon(points = [
                        [-mouth_width / 2, -4.5],
                        [mouth_width / 2, -4.5],
                        [mouth_width / 2 + 2.8, 0.5],
                        [-mouth_width / 2 - 2.8, 0.5]
                    ]);

            // Top USB-C plug shoulder relief chamfer (stops plug head from slipping through)
            translate([cx, pocket_y, comb_height - 2.2])
                cylinder(d1 = cable_diameter, d2 = cable_diameter + 3.2, h = 2.4);
        }

        // B. Optional dual countersunk mounting holes in spine
        if (include_screw_holes == 1) {
            hole_xs = [
                tooth_width / 2 + pitch * 0.5,
                total_length - (tooth_width / 2 + pitch * 0.5)
            ];
            for (hx = hole_xs) {
                // Through hole along Y-axis (for front/back mount) or Z-axis (for flat under-desk mount)
                // Vertical under-desk mount holes on outer end flanges:
                translate([hx, spine_thickness / 2, -eps])
                    cylinder(d = screw_diameter, h = comb_height + eps * 2);
                translate([hx, spine_thickness / 2, comb_height - 3.2])
                    cylinder(d1 = screw_diameter, d2 = countersink_diameter, h = 3.4);
            }
        }
    }
}

// Center on build plate, flat Z=0 for zero-support printing
translate([-total_length / 2, -total_depth / 2, 0])
    cable_comb();
