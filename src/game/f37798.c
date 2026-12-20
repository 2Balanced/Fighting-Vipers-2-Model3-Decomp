/* FUNC 0x37798 0x348 */
/* RODATA 0xA0EA8 */
/* DATA 0x2742DC */
typedef struct { int w0; } Obj;
typedef struct { int w0; } Player;
register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern char D_30EDCC[];
extern int D_300000[81], D_300144[81];
extern int D_580BF8[], D_580BEC;
extern int next_test_value(char *, char *);
extern int F_33D68(unsigned char, int, int *);
extern void F_335A0();
extern void wait_vblank(void);
extern void draw_text(char *, char *, int, int, int, int);

char *D_2742DC[] = {"All Words", 0};

void F_37798(unsigned short *sums, char **names)
{
    unsigned int buf[16];
    unsigned int res[2], arg[2], lo, hi;
    unsigned int *p;
    unsigned int i, j, k, top;
    int m;

    while (next_test_value("Checksum ROM", D_2742DC) == 0) {
        top = 0x800000;
        m = F_33D68(0x77, 0x86000, D_580BF8);
        p = buf;
        for (i = 0; i < 8; i++) {
            arg[0] = (i << 24) | 0x100000;
            F_335A0(res, arg, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
            arg[0] = 0x700000;
            F_335A0(res, arg, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
            for (j = 0; j < 32; j++)
                wait_vblank();
            arg[0] = 0x700000;
            F_335A0(res, arg, D_300000, D_580BEC + 0x20, 0, 0, 0x16, 5, D_580BF8);
            lo = res[0] & 0xFFFF;
            hi = (res[0] >> 16) & 0xFFFF;
            arg[0] = (i << 24) | 0x800000;
            F_335A0(res, arg, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
            arg[0] = top;
            F_335A0(res, arg, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
            for (j = 0; j < 32; j++)
                wait_vblank();
            arg[0] = top;
            F_335A0(res, arg, D_300000, D_580BEC + 0x20, 0, 0, 0x16, 5, D_580BF8);
            lo += res[0] & 0xFFFF;
            hi += (res[0] >> 16) & 0xFFFF;
            *p++ = lo & 0xFFFF;
            *p++ = hi & 0xFFFF;
        }
        for (k = 0; k < 16; k++) {
            if (*sums++ == buf[k])
                draw_text("GOOD", D_30EDCC, 0x27, k * 2 + 9, 0, 0);
            else
                draw_text("BAD ", D_30EDCC, 0x27, k * 2 + 9, 0, 0);
            draw_text(*names++, D_30EDCC, 0xF, k * 2 + 9, 0, 0);
        }
        F_33D68(0x77, m, D_580BF8);
    }
}
