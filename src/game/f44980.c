/* FUNC 0x44980 0x1F8 */
/* RODATA 0xA15A8 */
typedef struct {
    short *len;                    /* 0x0 */
    char pad4[0x18 - 4];
} Mot;                             /* 0x18 */

typedef struct {
    unsigned char b0;              /* 0x0 */
    char pad1[5];
    short h6;                      /* 0x6 */
} Follow;

extern unsigned char D_580F00;
extern short D_FF980002;
extern Mot D_FF980008[];
extern unsigned char *const D_B4368[];
extern struct { char *name[0x200]; } *D_27439C;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);

void F_44980(void)
{
    short no[0x200];
    short want[0x200];
    short len[0x200];
    char buf[16];
    short i, n, cnt;
    Follow *f;

    if (!(D_580F00 & 0x80))
        return;
    cnt = D_FF980002;
    n = 0;
    f = 0;
    for (i = 1; i <= cnt; i++) {
        Mot *m = &D_FF980008[i];
        unsigned char *p = D_B4368[i - 1];
        short l;

        p += 0xC;
        f = (Follow *)p;
        l = *m[-1].len;
        if (f->b0 == 2) {
            short w = f->h6;

            if (w > l) {
                no[n] = i;
                want[n] = w;
                len[n] = l;
                n++;
            }
        }
    }
    if (n != 0) {
        draw_text("wrong data for mothead. follow2_coma > length", D_30EDCC, 0xA, 2, 0, 0);
        for (i = 0; i < n; i++) {
            *(char **)buf = D_27439C->name[no[i]];
            draw_text(*(char **)buf, D_30EDCC, 0xA, i + 5, 0, 0);
            F_3DD5C(buf, "%d", want[i]);
            draw_text(buf, D_30EDCC, 0x26, i + 5, 0, 0);
            F_3DD5C(buf, "%d", len[i]);
            draw_text(buf, D_30EDCC, 0x32, i + 5, 0, 0);
        }
        while (1)
            ;
    }
}
