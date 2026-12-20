/* FUNC 0x6C04C 0x1E4 */
/* RODATA 0xB2638 */
extern unsigned char D_30EDCC[];
extern short D_5814D6;
extern char *D_EC9FC[];
extern int D_EC020[];
extern void F_3B498(void);
extern int F_3DD5C(char *, const char *, ...);
extern void draw_text(char *, unsigned char *, int, int, int, int);

void F_6C04C(void)
{
    char buf[0x100];

    F_3B498();
    draw_text("SOUND TEST", D_30EDCC, 0x1A, 5, 0, 0);
    draw_text("SOUND_NO   :", D_30EDCC, 0x10, 0x10, 0, 0);
    F_3DD5C(buf, "%d", D_5814D6);
    draw_text(buf, D_30EDCC, 0x1D, 0x10, 0, 0);
    draw_text("SOUND_NAME :", D_30EDCC, 0x10, 0x12, 0, 0);
    F_3DD5C(buf, "%s", D_EC9FC[D_5814D6]);
    draw_text(buf, D_30EDCC, 0x1D, 0x12, 0, 0);
    draw_text("SOUND_CODE :", D_30EDCC, 0x10, 0x14, 0, 0);
    F_3DD5C(buf, "0x%08x", D_EC020[D_5814D6]);
    draw_text(buf, D_30EDCC, 0x1D, 0x14, 0, 0);
    draw_text("PRESS SERVICE+TEST BUTTON TO SEND SOUND CODE", D_30EDCC, 0xA, 0x29, 0, 0);
    draw_text("PRESS SERVISE BUTTON TO SELECT SOUND", D_30EDCC, 0xE, 0x2B, 0, 0);
    draw_text("PRESS TEST BUTTON TO EXIT", D_30EDCC, 0x12, 0x2D, 0, 0);
}
