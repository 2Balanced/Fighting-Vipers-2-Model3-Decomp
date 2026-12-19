/* FUNC 0x69178 0x208 */
typedef struct {
    char pad0[0x30];
    float f30;                     /* 0x30 */
    char pad34[4];
    float f38;                     /* 0x38 */
    char pad3C[0x54 - 0x3C];
    int flags;                     /* 0x54 */
    char pad58[2];
    short s5A;                     /* 0x5A */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x70 - 0x60];
} Part;                            /* 0x70 */

typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF44 - 0xB9];
    int wF44;                      /* 0xF44 */
    Part parts[14];                /* 0xF48 */
    Part parts2[10];               /* 0x1568 */
    char pad19C8[0x6DB8 - 0x19C8];
    char m6DB8[1];                 /* 0x6DB8 */
} G;

typedef struct {
    char pad[0xA0];
} Ent;

register G *g asm("r14");
extern unsigned char D_581452;
extern Ent D_4730A0[], D_473048[];
extern void F_1FC0(void), F_201C(void), F_213C(void);
extern float F_44860(float, float);
extern void F_8160(float);
extern void F_21C0(void *);
extern void F_67B18(int, int, int);
extern void F_6784();
extern void F_6B3C(int);

void F_69178(signed char n)
{
    Part *p;
    signed char cnt;
    short id;

    if (D_581452 == 3 && n != 0)
        return;
    p = g->parts;
    if (g->wF44 & 4) {
        cnt = 14;
    } else if (g->wF44 & 8) {
        cnt = 10;
        p += 14;
    } else
        return;
    F_1FC0();
    while ((unsigned int)cnt-- > 0) {
        if (!(p->flags & 1)) {
            p++;
            continue;
        }
        if (p->flags & 2) {
            if (n == 1 || (p->flags & 4) || D_581452 == 3) {
                p++;
                continue;
            }
        }
        F_213C();
        if (n == 0) {
            id = p->s5A;
        } else {
            F_8160(F_44860(p->f30, p->f38));
            F_21C0(g->m6DB8);
            id = p->s5E;
        }
        if (g->bB8 == 4 && ((p->flags >> 11) & 1) && n == 0) {
            F_21C0(&D_4730A0[g->b8]);
            F_67B18(0, g->b8 * 8, 0);
            F_6784(&D_473048[g->b8]);
        } else {
            F_21C0(p);
            F_67B18(0, g->b8 * 8, 0);
            F_6B3C(id);
        }
        p++;
    }
    F_201C();
}
