/* FUNC 0x61C70 0x2D4 */
/* RODATA 0xB1830 */
/* DATA 0x279706 */
typedef struct {
    unsigned char no;              /* 0x0 */
    char pad1[7];
} Entry;                           /* 0x8 */

typedef struct {
    char pad0[0x3C];
    unsigned char b3C, b3D;        /* 0x3C */
} Book;

typedef struct {
    unsigned int wins;             /* 0x0 */
    char name[4];                  /* 0x4 */
} Best;                            /* 0x8 */

extern Entry D_2927E4[];
extern Book D_11F024;
extern Best D_11F760[];
extern char *D_2796B0[];
extern char D_580A40[];
extern unsigned int D_580A24;
extern unsigned short D_252F38[];

extern void F_3BD08();
extern int F_3DD5C(char *, const char *, ...);
extern void F_3C470();

short D_279706[] = {64, -64, 64, -64, 64, -64};

void F_61C70(unsigned char mode)
{
    Entry *e;
    unsigned char i, no, n;
    unsigned short y;
    unsigned int wins;
    char *name;

    switch (mode) {
    case 0:
        e = D_2927E4;
        n = 4;
        break;
    case 1:
        e = D_2927E4 + 4;
        n = 4;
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
        wins = D_11F760[no].wins;
        name = D_11F760[no].name;
        y = i * 5 + 10;
        if (D_580A24 < 0x1E) {
            D_279706[i] = i & 1 ? 4 - (0x1E - D_580A24) * 2 - (i - 1) / 2 : 0xE + (0x1E - D_580A24) * 2 - i / 2;
        } else if (D_580A24 < 0x122) {
            D_279706[i] = i & 1 ? 4 - (i - 1) / 2 : 0xE - i / 2;
        } else if (D_580A24 < 0x140) {
            D_279706[i] = i & 1 ? 4 - (D_580A24 - 0x122) * 2 - (i - 1) / 2 : 0xE + (D_580A24 - 0x122) * 2 - i / 2;
        }
        F_3BD08(D_252F38, 0x14, D_279706[i], y);
        if (wins <= 1)
            F_3DD5C(D_580A40, "%s %s%2d WIN", D_2796B0[no], name, wins);
        else
            F_3DD5C(D_580A40, "%s %s%2d WINS", D_2796B0[no], name, wins);
        F_3C470(D_580A40, D_279706[i] + 4, y + 1, 3);
    }
}
