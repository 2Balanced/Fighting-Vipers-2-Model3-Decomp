/* FUNC 0x619CC 0x2A4 */
/* RODATA 0xB1818 */
/* DATA 0x279712 */
typedef struct {
    unsigned char no;              /* 0x0 */
    char pad1[7];
} Entry;                           /* 0x8 */

typedef struct {
    char pad0[0x3C];
    unsigned char b3C, b3D;        /* 0x3C */
    char pad3E[0x280 - 0x3E];
    unsigned int wins[32];         /* 0x280 */
} Book;

extern Entry D_2927E4[];
extern Book D_11F024;
extern char *D_2796B0[];
extern char D_580A40[];
extern unsigned int D_580A24;

extern void F_3BB44();
extern int F_3DD5C(char *, const char *, ...);
extern void F_3C470();

short D_279712[] = {64, -64, 64, -64, 64, -64, 0, 0, 1920};

void F_619CC(unsigned char mode)
{
    Entry *e;
    unsigned char i, no, n;
    unsigned short y;
    unsigned int wins;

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
        wins = D_11F024.wins[no];
        y = i * 5 + 10;
        if (D_580A24 < 0x1E) {
            D_279712[i] = i & 1 ? 4 - (0x1E - D_580A24) * 2 - (i - 1) / 2 : 0x16 + (0x1E - D_580A24) * 2 - i / 2;
        } else if (D_580A24 < 0x122) {
            D_279712[i] = i & 1 ? 4 - (i - 1) / 2 : 0x16 - i / 2;
        } else if (D_580A24 < 0x140) {
            D_279712[i] = i & 1 ? 4 - (D_580A24 - 0x122) * 2 - (i - 1) / 2 : 0x16 + (D_580A24 - 0x122) * 2 - i / 2;
        }
        F_3BB44(0xA7, D_279712[i], y, 0);
        if (wins <= 1)
            F_3DD5C(D_580A40, "%s %3d WIN", D_2796B0[no], wins);
        else
            F_3DD5C(D_580A40, "%s %3d WINS", D_2796B0[no], wins);
        F_3C470(D_580A40, D_279712[i] + 4, y + 1, 3);
    }
}
