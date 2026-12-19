/* FUNC 0x62478 0xB4 */
typedef struct {
    char pad[0x54];
    int w54;                              /* 0x54 */
    char pad1[0x60 - 0x58];
    int w60;                              /* 0x60 */
    char pad2[0x91 - 0x64];
    unsigned char b91;                    /* 0x91 */
    char pad3[0x96 - 0x92];
    unsigned char b96;                    /* 0x96 */
    signed char b97;                      /* 0x97 */
} Obj;

typedef struct {
    char pad[0xB8];
    unsigned char bB8;                    /* 0xB8 */
    char pad1[0x2318 - 0xB9];
    unsigned char b2318;                  /* 0x2318 */
} Globals;

register Obj *cur asm("r12");
register Globals *g asm("r14");

extern unsigned int D_591D14;
extern void F_6252C(void), F_626BC(void), F_62B40(void), F_62C28(void);
extern void F_62ED4(void), F_6457C(void);
extern unsigned char F_64780(unsigned char);
extern void F_64504(unsigned short, void *);
typedef struct {
    unsigned short **tab;          /* 0x0 */
    int n;                         /* 0x4 */
} Set;

extern Set D_846F8[];

void F_62478(void)
{
    unsigned short *e;

    if (D_591D14 & 0x4000000)
        return;
    if (cur->b96 != 0) {
        F_626BC();
        if ((cur->w60 & 1) && cur->b97 && !(cur->w54 & 1)) {
            unsigned short **t = D_846F8[g->bB8].tab;
            e = t[cur->b97];
            F_64504(*e, e);
        }
        F_6457C();
        g->b2318 = F_64780(cur->b91);
    } else {
        F_6252C();
        F_626BC();
        F_62B40();
        F_62C28();
        F_62ED4();
    }
}
