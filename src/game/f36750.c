/* FUNC 0x36750 0xAC8 */
/* RODATA 0xA0CFC */
register int *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern char D_2742C0[];
extern int D_580BEC;
extern char *D_1104A8;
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

void F_36750(int *m, int mode)
{
    int out[4], in[4];
    char num[16];
    char text[0x80];
    char *msg[2];
    char *title, *test;
    unsigned int a;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    in[1] = 0;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = F_1F90("Video Mem Test Menu", D_2742C0);
        if (k != 0)
            break;
        title = "VM Quick Test";
        F_33D68(0x77, 0x10000, m);
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a | 0x200000;
            F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
        }
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
            in[0] = a;
            r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-DRAM B0");
            if (r == 1) {
                test = "Walk 1's-DRAM B0";
                break;
            }
        }
        if (r != 1) {
            for (a = 1; a <= 0x7FFFF; a <<= 1) {
                in[0] = a | 0x300000;
                F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                in[0] = a;
                F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
            }
            for (a = 1; a <= 0x7FFFF; a <<= 1) {
                in[0] = a | 0x100000;
                F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                in[0] = a;
                r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-DRAM B1");
                if (r == 1) {
                    test = "Walk 1's-DRAM B1";
                    break;
                }
            }
            if (r != 1) {
                for (a = 1; a <= 0x3F; a <<= 1) {
                    in[0] = a | 0x600000;
                    F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                    in[0] = a;
                    F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
                }
                for (a = 1; a <= 0x3F; a <<= 1) {
                    in[0] = a | 0x400000;
                    F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                    in[0] = a;
                    r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-SRAM LSBs");
                    if (r == 1) {
                        test = "Walk 1's-SRAM LSBs";
                        break;
                    }
                }
                if (r != 1) {
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = a | 0x600200;
                        F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                        in[0] = a;
                        F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
                    }
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = a | 0x400200;
                        F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                        in[0] = a;
                        r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-SRAM MSBs");
                        if (r == 1) {
                            test = "Walk 1's-SRAM MSBs";
                            break;
                        }
                    }
                    if (r != 1) {
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = (~a & 0x7FFFF) | 0x200000;
                            F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                            in[0] = ~a & 0x7FFFF;
                            F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
                        }
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = ~a & 0x7FFFF;
                            F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                            in[0] = ~a & 0x7FFFF;
                            r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-DRAM B0");
                            if (r == 1) {
                                test = "Walk 0's-DRAM B0";
                                break;
                            }
                        }
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = (~a & 0x7FFFF) | 0x300000;
                            F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                            in[0] = (~a & 0x7FFFF) | 0x100000;
                            F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
                        }
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = (~a & 0x7FFFF) | 0x100000;
                            F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                            r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-DRAM B1");
                            if (r == 1) {
                                test = "Walk 0's-DRAM B1";
                                break;
                            }
                        }
                        if (r != 1) {
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x600000;
                                F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                                in[0] = (~a & 0x3F) | 0x400000;
                                F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
                            }
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x400000;
                                F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                                r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-SRAM LSBs");
                                if (r == 1) {
                                    test = "Walk 0's-SRAM LSBs";
                                    break;
                                }
                            }
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x600200;
                                F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                                in[0] = (~a & 0x3F) | 0x400200;
                                F_335A0(out, in, D_300144, D_580BEC + 0x30, 0, 0, 0xD, 5, m);
                            }
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x400200;
                                F_335A0(out, in, D_300144, D_580BEC + 0x17, 0, 0, 0xC, 5, m);
                                r = F_33BB8(out, in, D_300000, D_580BEC + 0x30, 0, 0, 0xD, 5, m, in, "EARTH VM-SRAM MSBs");
                                if (r == 1) {
                                    test = "Walk 0's-SRAM MSBs";
                                    break;
                                }
                            }
                            if (mode != 0)
                                k = 99;
                        }
                    }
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
        F_1CB4(r, D_1104A8, msg);
    }
}
