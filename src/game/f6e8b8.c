/* FUNC 0x6E8B8 0x1E8 */
/* RODATA 0xB3D8C */
typedef struct {
    signed char x, y;              /* 0x0 */
    char pad2[2];
    char *s;                       /* 0x4 */
} Msg;

extern const Msg D_B3420[];
extern unsigned char D_30EDCC[];
extern signed char D_581588;
extern int D_580EB4;
extern unsigned char D_58FD9B;
extern void F_3B498(void);
extern int F_3DD5C(char *, const char *, ...);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern void F_6EAA0(void), F_6EE50(void), F_6F0CC(void), F_6F360(void), F_6F58C(void);

void F_6E8B8(void)
{
    char buf[0x100];
    signed char i = D_581588;

    F_3B498();
    F_3DD5C(buf, "BOOKKEEPING  %d/%d", i + 1, 5);
    draw_text(buf, D_30EDCC, 0x17, 3, 0, 0);
    draw_text(D_B3420[i].s, D_30EDCC, D_B3420[i].x, D_B3420[i].y, 0, 0);
    switch (i) {
    case 0:
        F_6EAA0();
        break;
    case 1:
        F_6EE50();
        break;
    case 2:
        F_6F0CC();
        break;
    case 3:
        F_6F360();
        break;
    case 4:
        F_6F58C();
        break;
    }
    draw_text("PRESS SERVICE BUTTON TO CONTINUE", D_30EDCC, 0xF, 0x2D, 0, 0);
    draw_text("PRESS TEST    BUTTON TO EXIT    ", D_30EDCC, 0xF, 0x2E, 0, 0);
    if (D_580EB4 & 0x40525208)
        i++;
    else if (D_580EB4 & 0xA4A400)
        i--;
    else if (D_580EB4 & 0x80010104)
        D_58FD9B = 0;
    if (i < 0)
        i = 4;
    else if (i == 5)
        i = 0;
    D_581588 = i;
}
