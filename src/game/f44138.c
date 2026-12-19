/* FUNC 0x44138 0x13C */
typedef struct {
    char pad0[0xB8];
    unsigned char bB8, bB9;        /* 0xB8 */
} Player;

typedef struct {
    char pad0[0x66];
    unsigned short h66[2];         /* 0x66 */
    unsigned short h6A[2];         /* 0x6A */
} Chara;

extern Player **D_2748D0[];
extern Chara *D_7F9CC[];
extern unsigned char D_2748B8[], D_2748BC[];
extern int D_2750DC, D_2750E0, D_2750D4, D_2750CC, D_2750C8, D_2750C4;
extern void F_55A3C(int, int, int, int);
extern void F_55A04();

void F_44138(unsigned char no)
{
    Player *p = *D_2748D0[no];
    Chara *c;

    if (p->bB8 != D_2748B8[no] || p->bB9 != D_2748BC[no]) {
        D_2748B8[no] = p->bB8;
        D_2748BC[no] = p->bB9;
        c = D_7F9CC[p->bB8];
        F_55A3C(c->h66[p->bB9], 0, 0, no);
        if (c->h6A[p->bB9] != 0xFF)
            F_55A3C(c->h6A[p->bB9], 0, 0, no + 3);
        else
            F_55A04(no + 3);
        D_2750DC = 0;
        D_2750E0 = 0;
        D_2750D4 = 0;
        D_2750CC = 0;
        D_2750C8 = 0;
        D_2750C4 = 0;
    }
}
