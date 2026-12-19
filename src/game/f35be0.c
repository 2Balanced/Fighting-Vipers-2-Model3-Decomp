/* FUNC 0x35BE0 0x520 */
/* RODATA 0xA0B64 */
register int *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern char D_2742A4[];
extern int D_580BEC;
extern char *D_1104A0;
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

void F_35BE0(int mode)
{
    char num[16];
    char text[0x80];
    int out[2], in[2];
    char *msg[2];
    char *title, *test;
    unsigned int a;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = F_1F90("Polygon FIFO Test Menu", D_2742A4);
        if (k != 0)
            break;
        title = "Poly FIFO Quick Test";
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            F_33D68(0x77, 0x38010, D_580BF8);
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x12, 5, D_580BF8);
            F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x13, 5, D_580BF8);
            F_33D68(0x77, 0x38000, D_580BF8);
            F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0x14, 5, D_580BF8);
        }
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            F_33D68(0x77, 0x38010, D_580BF8);
            in[0] = a + 1;
            F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x12, 5, D_580BF8);
            in[0] = a;
            F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x13, 5, D_580BF8);
            F_33D68(0x77, 0x28000, D_580BF8);
            r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0x15, 5, D_580BF8, in, "Venus Poly FIFO");
            if (r == 1) {
                test = "Walk 1's";
                break;
            }
        }
        if (r != 1) {
            F_33D68(0x77, 0x38010, D_580BF8);
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                F_33D68(0x77, 0x38010, D_580BF8);
                in[0] = ~a;
                F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x12, 5, D_580BF8);
                F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x13, 5, D_580BF8);
                F_33D68(0x77, 0x38000, D_580BF8);
                F_335A0(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0x14, 5, D_580BF8);
            }
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                F_33D68(0x77, 0x38010, D_580BF8);
                in[0] = ~a + 1;
                F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x12, 5, D_580BF8);
                in[0] = ~a;
                F_335A0(out, in, D_300144, D_580BEC + 0x12, 0, 0, 0x13, 5, D_580BF8);
                F_33D68(0x77, 0x28000, D_580BF8);
                r = F_33BB8(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0x15, 5, D_580BF8, in, "Venus Poly FIFO");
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
        } else {
            F_1E34(msg[0], 0);
        }
        F_1CB4(r, D_1104A0, msg);
    }
}
