/* FUNC 0x61438 0x290 */
/* RODATA 0xB17E8 */
typedef struct {
    unsigned int time;             /* 0x0 */
    unsigned char b4;              /* 0x4 */
    unsigned char chr;             /* 0x5 */
    char pad6[2];
    char name[4];                  /* 0x8 */
} Rank;                            /* 0xC */

extern Rank D_11F668[];
extern char D_27969C[], D_2796A0[], D_2796A4[], D_2796A8[];
extern char *D_2796B0[];
extern short D_2796F0[];
extern unsigned int D_580A24;
extern char D_580A40[];
extern void F_3BB44();
extern void F_3C470();
extern int F_3DD5C(char *, const char *, ...);

void F_61438(unsigned char page)
{
    int n = page ? 5 : 0;
    Rank *r = &D_11F668[n];
    unsigned char rank = n + 1;
    unsigned char i, chr, min, sec, frac;
    unsigned short y;
    unsigned int t;
    char *s, *name;

    for (i = 0; i < 5; i++) {
        switch (rank) {
        case 1:
            s = D_27969C;
            break;
        case 2:
            s = D_2796A0;
            break;
        case 3:
            s = D_2796A4;
            break;
        default:
            s = D_2796A8;
            break;
        }
        t = r->time;
        chr = r->chr;
        name = r->name;
        if (t >= 6000 * 64) {
            min = 99;
            sec = 59;
            frac = 99;
        } else {
            min = t / 64 / 60;
            sec = t / 64 % 60;
            frac = (t & 0x3F) * 100 / 64;
        }
        y = i * 5 + 10;
        if (D_580A24 < 150) {
            D_2796F0[i] = 0x41 - (D_580A24 * 2 - i * 30);
            if (D_2796F0[i] < 5)
                D_2796F0[i] = 5;
        } else if (D_580A24 < 290) {
            D_2796F0[i] = 5;
        } else if (D_580A24 < 320) {
            D_2796F0[i] -= 2;
        }
        F_3BB44(0xA6, D_2796F0[i], y, 0);
        F_3DD5C(D_580A40, "%2d%s %02d'%02d\"%02d %s%s", rank, s, min, sec, frac, name, D_2796B0[chr]);
        F_3C470(D_580A40, D_2796F0[i] + 3, y + 1, 3);
        r++;
        rank++;
    }
}
