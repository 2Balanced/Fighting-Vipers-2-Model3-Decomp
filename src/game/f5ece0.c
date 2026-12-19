/* FUNC 0x5ECE0 0x118 */
typedef struct {
    int w0;                        /* 0x0 */
    void (*p4)(void);              /* 0x4 */
    unsigned char b8;              /* 0x8 */
    char pad9[0xE2 - 9];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0x5DD4 - 0xE3];
    unsigned char b5DD4;           /* 0x5DD4 */
} Obj;

register Obj *cur asm("r12");

extern Obj *D_75108, *D_7510C, *D_7511C, *D_75120, *D_7515C;
extern unsigned char D_581457, D_58145A, D_58145C, D_58145F;
extern unsigned char D_58FDAA, D_58FDB0;
extern int D_58FD54;
extern void F_5EDF8(void), F_5F004(void);

void F_5ECE0(void)
{
    if (D_58145C == 8 && D_58145F == 0 && D_58145A != 3) {
        if (D_58145A == 1) {
            if (D_581457 == 1)
                D_58FD54 = 0x40;
        } else {
            if (D_581457 == 0)
                D_58FD54 = 0x40;
        }
    }
}

void F_5ED48(void)
{
    D_58FDAA = 0;
    if (D_75108->w0 & 7)
        D_58FDAA = 1;
    if (D_7510C->w0 & 7)
        D_58FDAA |= 2;
    D_7515C->bE2 = 0;
    if (cur->b8 == 0)
        D_7511C->b5DD4 = 0;
    else
        D_75120->b5DD4 = 0;
    cur->p4 = F_5EDF8;
    D_58FDB0 = 1;
    F_5F004();
}
