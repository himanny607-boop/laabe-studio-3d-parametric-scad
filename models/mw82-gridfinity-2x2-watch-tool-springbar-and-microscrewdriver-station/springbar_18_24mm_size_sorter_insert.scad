// MW82 Part 2: 18mm/20mm/22mm/24mm Spring-Bar Size-Sorter Insert
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
srt_w = 74.0; srt_d = 48.0; srt_h = 16.0;

module springbar_sorter_insert() {
    difference() {
        cube([srt_w, srt_d, srt_h]);
        for (k = [0:3]) {
            translate([6.0, 5.0 + k*10.5, 6.0]) cube([62.0, 7.5, srt_h]);
        }
    }
}
springbar_sorter_insert();
