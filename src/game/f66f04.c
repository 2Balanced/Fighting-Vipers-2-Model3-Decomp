/* FUNC 0x66F04 0xA4 */
typedef struct {
    char pad[0xE2];
    unsigned char bE2;
} Obj;

extern int D_581950;
extern int D_581738;
extern unsigned char D_2797A8;
extern Obj *D_7515C;
extern void F_5648(void);
extern void F_6B3C(int);
extern void F_56BC(void);

void F_66F04(void)
{
    int flags = D_581950;

    F_5648();
    if (D_7515C->bE2 != 3) {
        if ((D_2797A8 | (D_581738 & 0x40000000)) != 0 && !(flags & 1))
            F_6B3C(0x6a5);
        if (!(flags & 4))
            F_6B3C(0x6a2);
        if (!(flags & 8))
            F_6B3C(0x6a0);
        if (!(flags & 0x10))
            F_6B3C(0x69f);
    }
    F_56BC();
}
