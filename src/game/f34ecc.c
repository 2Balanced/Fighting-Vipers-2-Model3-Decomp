/* FUNC 0x34ECC 0x1C4 */
/* RODATA 0xA08A4 */
/* DATA 0x274248 */
extern int chip_pixel_0[], chip_pixel_1[];
extern int chip_texture_00[], chip_texture_01[], chip_texture_10[], chip_texture_11[];
extern int jtag_other_chips;
extern int D_1104AC, D_1104B0, D_1104B4, D_1104B8;
extern int next_test_value(char *, char *);
extern void test_culling_memory(void), test_polygon_memory(int), test_polygon_fifo(int);
extern void test_depth_buffer(int *, int), test_video_memory(int *, int);
extern void test_texture_memory(int, int, int, int, int, int, int, int, int, int *, int, int);

/* The menu of the memory tests, ended by 0. */
char *D_274248[] = {
    "Check Culling Memory", "Check Polygon Memory", "Check Polygon FIFO",
    "Check Depth Buffer Memory 0", "Check Depth Buffer Memory 1", "Check Video Memory 0",
    "Check Video Memory 1", "Check Texture Memory 00", "Check Texture Memory 01",
    "Check Texture Memory 10", "Check Texture Memory 11", 0,
};

/* The menu of the memory tests. */
void memory_test_menu(void)
{
    for (;;) {
        switch (next_test_value("Memory Test Menu", D_274248)) {
        case 0:
            test_culling_memory();
            break;
        case 1:
            test_polygon_memory(0);
            break;
        case 2:
            test_polygon_fifo(0);
            break;
        case 3:
            test_depth_buffer(chip_pixel_0, 0);
            break;
        case 4:
            test_depth_buffer(chip_pixel_1, 0);
            break;
        case 5:
            test_video_memory(chip_pixel_0, 0);
            break;
        case 6:
            test_video_memory(chip_pixel_1, 0);
            break;
        case 7:
            test_texture_memory(0x80, jtag_other_chips + 0x18, 0, 0, 0xA, jtag_other_chips + 0x40, 0, 0, 0xB,
                                chip_texture_00, D_1104AC, 0);
            break;
        case 8:
            test_texture_memory(0x80, jtag_other_chips + 0x18, 0, 0, 0xA, jtag_other_chips + 0x40, 0, 0, 0xB,
                                chip_texture_01, D_1104B0, 0);
            break;
        case 9:
            test_texture_memory(0x80, jtag_other_chips + 0x18, 0, 0, 0xA, jtag_other_chips + 0x40, 0, 0, 0xB,
                                chip_texture_10, D_1104B4, 0);
            break;
        case 10:
            test_texture_memory(0x80, jtag_other_chips + 0x18, 0, 0, 0xA, jtag_other_chips + 0x40, 0, 0, 0xB,
                                chip_texture_11, D_1104B8, 0);
            break;
        default:
            return;
        }
    }
}
