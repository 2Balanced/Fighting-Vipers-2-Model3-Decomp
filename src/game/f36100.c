/* FUNC 0x36100 0x650 */
/* RODATA 0xA0BF0 */
register int *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern char D_2742B4[];
extern int D_580BEC;
extern char *D_1104A4;
extern int D_300000[], D_300144[];
extern int F_1F90(char *, char *);
extern int F_33D68(unsigned char, int, int *);
extern void F_335A0();
extern int F_33BB8();
extern void F_1DF8(char *, unsigned int);
extern void F_1EB0(char *, char *);
extern void F_1E34(char *, int);
extern void F_1CB4(int, char *, char **);
extern char *strcpy(char *, const char *);

void F_36100(int *m, int mode)
{
    int out[4], in[4];
    char num[16];
    char text[0x80];
    char *msg[2];
    char *title, *test;
    unsigned int a, b, i;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = F_1F90("Depth Buffer Test Menu", D_2742B4);
        if (k != 0)
            break;
        title = "DBM Quick Test";
        F_33D68(0x77, 0x8000, m);
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a | 0x100000;
            F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0xB, 5, m);
        }
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
            in[0] = a;
            r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0xB, 5, m, in, "EARTH DBM-DRAM (walk 1's)");
            if (r == 1) {
                test = "Walk 1's-DRAM";
                break;
            }
        }
        for (a = 1; a <= 0x3F; a <<= 1) {
            in[0] = a | 0x300000;
            F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
            in[0] = a | 0x200000;
            F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0xB, 5, m);
        }
        if (r != 1) {
            for (a = 1; a <= 0x3F; a <<= 1) {
                in[0] = a | 0x200000;
                F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
                in[0] = a | 0x200000;
                r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0xB, 5, m, in, "EARTH DBM-SRAM (walk 1's)");
                if (r == 1) {
                    test = "Walk 1's-SRAM";
                    break;
                }
            }
            if (r != 1) {
                for (i = 0; i <= 0x1FF; i++) {
                    in[0] = (i << 10) | 0x100000;
                    F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
                    for (b = 1; b <= 0x27F; b <<= 1) {
                        in[0] = (~i << 10) & ~b;
                        F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0xB, 5, m);
                    }
                }
                for (i = 0; i <= 0x1FF; i++) {
                    in[0] = i << 10;
                    F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
                    for (b = 1; b <= 0x27F; b <<= 1) {
                        in[0] = (~i << 10) & ~b;
                        r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0xB, 5, m, in, "EARTH DBM-DRAM (walk 0's)");
                        if (r == 1) {
                            test = "Walk 0's-DRAM";
                            break;
                        }
                    }
                }
                if (r != 1) {
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = (~a & 0x3F) | 0x300000;
                        F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
                        in[0] = (~a & 0x3F) | 0x200000;
                        F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0xB, 5, m);
                    }
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = (~a & 0x3F) | 0x200000;
                        F_335A0(out, in, D_300144, D_580BEC + 0x16, 0, 0, 0xA, 5, m);
                        r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0xB, 5, m, in, "EARTH DBM-SRAM (walk 0's)");
                        if (r == 1) {
                            test = "Walk 0's-SRAM";
                            break;
                        }
                    }
                    if (mode != 0)
                        k = 99;
                }
            }
        }
        if (r == 1) {
            F_1DF8(num, a);
            strcpy(msg[0], "Adrs  : ");
            F_1EB0(msg[0], num);
        } else {
            F_1E34(msg[0], 0);
        }
        F_1CB4(r, D_1104A4, msg);
    }
}
