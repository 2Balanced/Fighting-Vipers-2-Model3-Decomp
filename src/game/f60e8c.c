/* FUNC 0x60E8C 0xB4 */
typedef struct {
    char pad[0x30];
    unsigned char c30;   /* 0x30 */
    char pad2[3];
    unsigned char c34;   /* 0x34 */
} S120520;

extern unsigned char D_58FDB3;
extern int D_274634;
extern S120520 D_120520;
extern void F_61070(void);
extern void F_61264(void);
extern void F_612D0(void);

void F_60E8C(void)
{
    D_274634 = 0;
    switch (D_58FDB3) {
    case 0:
        if (D_120520.c30)
            F_61264();
        else if (D_120520.c34)
            F_612D0();
        else
            F_61070();
        break;
    case 1:
    case 3:
        F_61070();
        break;
    case 2:
        if (D_120520.c34)
            F_612D0();
        else if (D_120520.c30)
            F_61264();
        else
            F_61070();
        break;
    }
}
