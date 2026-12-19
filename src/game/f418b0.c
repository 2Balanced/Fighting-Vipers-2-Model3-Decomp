/* FUNC 0x418B0 0xB4 */
typedef struct {
    int a;
    int type;
} Rec;

extern int D_58FD4C;
extern void F_213D4(int);
extern void F_2141C(void);
extern void F_7510(int);

void F_418B0(short a, short b, Rec **pp)
{
    Rec *p = *pp;

    if (a == b && !(D_58FD4C & 0xC0000)) {
        if (p->type == 0xA02E15)
            F_213D4(0);
        else if (p->type == 0xA02C04)
            F_213D4(1);
        else if (p->type == 0xA02E08)
            F_2141C();
        else
            F_7510(p->type);
    }
    p++;
    *pp = p;
}
