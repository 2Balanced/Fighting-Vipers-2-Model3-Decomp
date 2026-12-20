/* FUNC 0x6EAA0 0x3B0 */
/* RODATA 0xB3DE8 */
typedef struct {
    signed char x, y;              /* 0x0 */
    char pad2[2];
    char *s;                       /* 0x4 */
} Line;                            /* 0x8 */

typedef struct {
    char *name;                    /* 0x0 */
    unsigned char no;              /* 0x4 */
} Entry;                           /* 0x8 */

typedef struct {
    char pad0[0x170];
    int w170, w174, w178, w17C;    /* 0x170 */
    char pad180[0x264 - 0x180];
    int w264, w268, w26C, w270, w274, w278;    /* 0x264 */
    char pad27C[0x3C0 - 0x27C];
    int w3C0[32];                  /* 0x3C0 */
} Book;

typedef struct {
    unsigned short days, h, m, s;  /* 0x0 */
} Time;

extern const Line D_B3498[];
extern const char D_B3D20[];
extern Entry D_29284C[];
extern Book D_11F024;
extern Time D_580B7C;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);
extern void F_6F83C(unsigned int t);

void F_6EAA0(void)
{
    char buf[0x100];
    Entry *e = D_29284C;
    signed char i, j;
    int n;
    float f;

    for (j = 0, n = 0; j < 13; j++, e++)
        n += D_11F024.w3C0[e->no];
    for (i = 0; i < 20; i++) {
        draw_text(D_B3498[i].s, D_30EDCC, D_B3498[i].x, D_B3498[i].y, 0, 0);
        switch (i) {
        case 2:
            F_3DD5C(buf, "%d", D_11F024.w170 + D_11F024.w174);
            break;
        case 0:
            F_3DD5C(buf, "%d", D_11F024.w170);
            break;
        case 1:
            F_3DD5C(buf, "%d", D_11F024.w174);
            break;
        case 5:
            F_3DD5C(buf, "%d", D_11F024.w178 + D_11F024.w17C);
            break;
        case 3:
            F_3DD5C(buf, "%d", D_11F024.w178);
            break;
        case 4:
            F_3DD5C(buf, "%d", D_11F024.w17C);
            break;
        case 11:
            F_6F83C(D_11F024.w264);
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 9:
            F_6F83C(D_11F024.w268 + D_11F024.w26C + D_11F024.w270);
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 6:
            F_6F83C(D_11F024.w268);
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 7:
            F_6F83C(D_11F024.w26C);
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 8:
            F_6F83C(D_11F024.w270);
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 10:
            F_6F83C(D_11F024.w264 - (D_11F024.w268 + D_11F024.w26C + D_11F024.w270));
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 12:
            if (D_11F024.w264 != 0)
                f = (float)((D_11F024.w268 + D_11F024.w26C + D_11F024.w270) * 100) / (float)D_11F024.w264;
            else
                f = 0;
            F_3DD5C(buf, "%5.2f%%", f);
            break;
        case 16:
            F_3DD5C(buf, "%d", D_11F024.w274 + D_11F024.w278 + n);
            break;
        case 13:
            F_3DD5C(buf, "%d", D_11F024.w274);
            break;
        case 14:
            F_3DD5C(buf, "%d", n);
            break;
        case 15:
            F_3DD5C(buf, "%d", D_11F024.w278);
            break;
        case 19:
            F_6F83C((D_11F024.w268 + D_11F024.w26C) / (D_11F024.w274 + D_11F024.w278));
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 17:
            F_6F83C(D_11F024.w268 / D_11F024.w274);
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        case 18:
            F_6F83C(D_11F024.w26C / D_11F024.w278);
            F_3DD5C(buf, "%dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
            break;
        default:
            F_3DD5C(buf, D_B3D20);
            break;
        }
        draw_text(buf, D_30EDCC, 0x28, D_B3498[i].y, 0, 0);
    }
}
