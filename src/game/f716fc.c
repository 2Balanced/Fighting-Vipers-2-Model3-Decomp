/* FUNC 0x716FC 0x100 */
extern unsigned char D_58145A, D_58145C, D_58145F, D_581460;
extern int D_58142C, D_58FD90, D_58FD94;
extern unsigned char D_58FD9F;

typedef struct {
    char pad[0xB8];
    unsigned char b;               /* 0xB8 */
} Struct75;

typedef struct {
    char pad[0xC];
    int field;                     /* 0xC */
} Struct8D;

extern Struct75 *D_75120, *D_7511C;
extern Struct8D *D_8D118[];
extern unsigned char D_B414F[];

extern void F_712AC(void);
extern void F_44138(int);

void F_716FC(void)
{
    Struct75 *p;
    unsigned char idx;

    if (D_58145A == 1)
        p = D_75120;
    else
        p = D_7511C;
    idx = D_58145C;
    D_58142C = 1;
    D_58FD9F = D_581460;
    D_58FD90 = (int)&D_8D118[D_581460];
    D_58FD94 = D_8D118[D_581460]->field;

    p->b = (idx <= 0x3A) ? D_B414F[idx] : 9;
    F_712AC();

    if (D_58145C == 1 || D_58145F == 2)
        F_44138(0);
    if (D_58145C == 1 || D_58145F == 1)
        F_44138(1);
}
