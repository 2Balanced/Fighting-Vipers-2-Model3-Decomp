/* FUNC 0x356DC 0x504 */
/* RODATA 0xA0ACC */
register int *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern char D_274294[];
extern int D_580BEC;
extern char *D_11049C;
extern int D_580BF8[], D_300000[], D_300144[];
extern int F_1F90(char *, char *);
extern int F_33D68(unsigned char, int, int *);
extern void F_1EDC(int, int);
extern void F_335A0();
extern int F_33BB8();
extern void F_1DF8(char *, unsigned int);
extern void F_1EB0(char *, char *);
extern void F_1E34(char *, int);
extern void F_1CB4(int, char *, char **);
extern char *strcpy(char *, const char *);

void F_356DC(int mode)
{
    char num[16];
    char text[0x80];
    int out[2], in[2], one[2];
    char *msg[2];
    char *title, *test;
    unsigned int a;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    one[0] = 1;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = F_1F90("Polygon RAM Test Menu", D_274294);
        if (k != 0)
            break;
        title = "Poly RAM Quick Test";
        F_33D68(0x77, 0x0, D_580BF8);
        F_33D68(0x77, 0x2000, D_580BF8);
        F_1EDC(0, 5000);
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
            F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0x10, 5, D_580BF8);
            F_335A0(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
        }
        F_33D68(0x77, 0x6000, D_580BF8);
        F_1EDC(0, 5000);
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
            F_335A0(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
            r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0x11, 5, D_580BF8, in, "Venus Poly RAM");
            if (r == 1) {
                test = "Walk 1's";
                break;
            }
        }
        if (r != 1) {
            F_33D68(0x77, 0x2000, D_580BF8);
            F_1EDC(0, 5000);
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                in[0] = ~a & 0x3FFFF;
                F_335A0(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
                in[0] = ~a;
                F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0x10, 5, D_580BF8);
                F_335A0(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
            }
            F_33D68(0x77, 0x6000, D_580BF8);
            F_1EDC(0, 5000);
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                in[0] = ~a & 0x3FFFF;
                F_335A0(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
                F_335A0(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
                in[0] = ~a;
                r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0x11, 5, D_580BF8, in, "Venus Poly RAM");
            if (r == 1) {
                test = "Walk 0's";
                break;
            }
            }
            if (mode != 0)
                k = 99;
        }
        if (r == 1) {
            F_1DF8(num, a);
            strcpy(msg[0], "Adrs  : ");
            F_1EB0(msg[0], num);
            F_33D68(0x77, 0, D_580BF8);
        } else {
            F_1E34(msg[0], 0);
        }
        F_1CB4(r, D_11049C, msg);
    }
}
