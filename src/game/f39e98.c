/* FUNC 0x39E98 0x64 */
typedef struct {
    char pad[0x28];
    unsigned char a;      /* 0x28 */
    char pad1[0x2A - 0x29];
    unsigned char b;      /* 0x2A */
} Obj;

extern Obj *D_79F58[];
extern void F_3B498(int);

void F_39E98(int idx)
{
    Obj *p;

    if (idx != -1) {
        F_3B498(idx);
        p = D_79F58[idx];
        if (p->a + p->b + 3 <= 0x3E)
            p->a++;
    }
}
