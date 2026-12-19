/* FUNC 0x39DDC 0x64 */
typedef struct {
    char pad[0x29];
    unsigned char a;                  /* 0x29 */
    char pad1[0x2B - 0x2A];
    unsigned char b;                  /* 0x2B */
} Obj;

extern Obj *D_79F58[];
extern void F_3B498(int);

void F_39DDC(int i)
{
    Obj *p;

    if (i != -1) {
        F_3B498(i);
        p = D_79F58[i];
        if (p->a + p->b + 3 <= 0x3E)
            p->a++;
    }
}
