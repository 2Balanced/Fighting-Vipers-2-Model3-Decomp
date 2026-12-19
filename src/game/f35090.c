/* FUNC 0x35090 0x53C */
/* RODATA 0xA09EC */
register int *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern char D_274278[];
extern int D_580BEC;
extern int D_300000[], D_300144[], D_300288[];
extern int F_1F90(char *, char *);
extern int F_33D68(unsigned char, int, int *);
extern void F_335A0();
extern int F_33BB8();
extern void F_1DF8(char *, unsigned int);
extern void F_1EB0(char *, char *);
extern void F_1E34(char *, char *);
extern void F_1CB4(int, char *, char **);
extern char *strcpy(char *, const char *);

int F_35090(int size, int a1, int b1, int c1, int d1, int a2, int b2, int c2, int d2,
            int *m, char *pos, int mode)
{
    int out[8], in[8];
    char text[0x80];
    char num[16];
    char line[0x40];
    char title[0x40];
    int save[2];
    char *msg[2];
    char *name, *test;
    int k;
    unsigned int a, lim, bit;
    unsigned char r;

    lim = 1 << (a1 - D_580BEC - 1);
    msg[0] = text;
    r = 0;
    msg[1] = 0;
    strcpy(title, "Memory Test:");
    F_1EB0(title, pos);
    k = 0;
    bit = lim;
    F_335A0(save, in, D_300000, D_580BEC + 0x20, 0, 0, 8, 5, m);
    for (;;) {
        F_33D68(0x77, save[0], m);
        if (mode == 0)
            k = F_1F90(title, D_274278);
        F_33D68(0x77, size, m);
        if (k == 0) {
            name = "Quick Test";
            strcpy(line, "Walk 1's:");
            F_1EB0(line, pos);
            for (a = 1; a < lim; a <<= 1) {
                in[0] = a | bit;
                F_335A0(out, in, D_300144, a1, b1, c1, d1, 5, m);
                in[0] = a;
                F_335A0(out, in, D_300144, a2, b2, c2, d2, 5, m);
            }
            for (a = 1; a < lim; a <<= 1) {
                in[0] = a;
                F_335A0(out, in, D_300144, a1, b1, c1, d1, 5, m);
                r = F_33BB8(out, D_300288, D_300000, a2, b2, c2, d2, 5, m, in, line);
                if (r == 1) {
                    test = "Walk 1's";
                    break;
                }
            }
            if (r == 0) {
                strcpy(line, "Walk 0's:");
                F_1EB0(line, pos);
                for (a = 1; a < lim; a <<= 1) {
                    in[0] = ~a | bit;
                    F_335A0(out, in, D_300144, a1, b1, c1, d1, 5, m);
                    in[0] = ~a;
                    F_335A0(out, in, D_300144, a2, b2, c2, d2, 5, m);
                }
                for (a = 1; a < lim; a <<= 1) {
                    in[0] = ~a & ~bit;
                    F_335A0(out, in, D_300144, a1, b1, c1, d1, 5, m);
                    in[0] = ~a;
                    r = F_33BB8(out, D_300288, D_300000, a2, b2, c2, d2, 5, m, in, line);
                    if (r == 1) {
                        test = "Walk 0's";
                        break;
                    }
                }
            }
            if (mode != 0)
                k = 0x63;
        } else {
            F_33D68(0x77, save[0], m);
            return r;
        }
        F_33D68(0x77, save[0], m);
        if (r == 1) {
            F_1DF8(num, a);
            strcpy(msg[0], "Adrs  : ");
            F_1EB0(msg[0], num);
        } else {
            F_1E34(line, pos);
            F_1E34(msg[0], 0);
        }
        F_1CB4(r, pos, msg);
    }
}
