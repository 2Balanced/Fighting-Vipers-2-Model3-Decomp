/* FUNC 0x616C8 0x304 */
/* RODATA 0xB1804 */
/* DATA 0x2796FA */
typedef struct {
    unsigned char no;              /* 0x0 */
    char pad1[7];
} Entry;                           /* 0x8 */

typedef struct {
    char pad0[0x3C];
    unsigned char b3C, b3D;        /* 0x3C */
} Book;

typedef struct {
    unsigned int time;
    char name[4];
} Best;

extern Entry D_2927E4[];
extern Book D_11F024;
extern Best D_11F6E0[];
extern char *D_2796B0[];
extern char D_580A40[];
extern unsigned int D_580A24;

extern void F_3BB44();
extern int F_3DD5C(char *, const char *, ...);
extern void F_3C470();

short D_2796FA[] = {64, -64, 64, -64, 64, -64};

void F_616C8(unsigned char mode)
{
    unsigned int n = 4;
    Entry *e = D_2927E4;
    Best *b;
    unsigned char i, no, m, s, c;
    unsigned short y;
    unsigned int t;
    char *name;

    switch (mode) {
    case 0:
        break;
    case 1:
        e = D_2927E4 + 4;
        break;
    case 2:
        e = D_2927E4 + 8;
        n = 5;
        break;
    }
    for (i = 0; i < n; i++, e++) {
        no = e->no;
        if ((no == 0xD) & (D_11F024.b3C == 0))
            continue;
        if ((no == 0xE) & (D_11F024.b3D == 0))
            continue;
        b = &D_11F6E0[no];
        t = b->time;
        name = b->name;
        if (t > 0x5DBFF) {
            m = 99;
            s = 59;
            c = 99;
        } else {
            m = t / 3840;
            s = t / 64 % 60;
            c = t % 64 * 100 / 64;
        }
        y = i * 5 + 10;
        if (D_580A24 < 0x1E) {
            D_2796FA[i] = i & 1 ? 4 - (0x1E - D_580A24) * 2 - (i - 1) / 2 : 0xE + (0x1E - D_580A24) * 2 - i / 2;
        } else if (D_580A24 < 0x122) {
            D_2796FA[i] = i & 1 ? 4 - (i - 1) / 2 : 0xE - i / 2;
        } else if (D_580A24 < 0x140) {
            D_2796FA[i] = i & 1 ? 4 - (D_580A24 - 0x122) * 2 - (i - 1) / 2 : 0xE + (D_580A24 - 0x122) * 2 - i / 2;
        }
        F_3BB44(0xA5, D_2796FA[i], y, 0);
        F_3DD5C(D_580A40, "%s%02d'%02d\"%02d %s", name, m, s, c, D_2796B0[no]);
        F_3C470(D_580A40, D_2796FA[i] + 4, y + 1, 3);
    }
}
