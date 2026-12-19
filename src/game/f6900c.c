/* FUNC 0x6900C 0xE4 */
typedef struct {
    char pad0[0x30];
    float x;                        /* 0x30 */
    float y;                        /* 0x34 */
    float z;                        /* 0x38 */
    char pad3c[0x54 - 0x3C];
    int flags;                      /* 0x54 */
    char pad58[0x60 - 0x58];
    unsigned short a;               /* 0x60 */
    unsigned short b;               /* 0x62 */
    unsigned short c;               /* 0x64 */
} Obj;

typedef struct {
    char pad0[8];
    signed char id;                 /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char mode;             /* 0xB8 */
} Globals;

register Globals *g asm("r14");

extern char D_4730A0[];
extern char D_473048[];

extern void F_1FC0(void);
extern void F_213C(void);
extern void F_2610(float, float, float);
extern void F_2430(int);
extern void F_23B0(int);
extern void F_24B0(int);
extern void F_20D4(void *);
extern int F_224C0();
extern void F_201C(void);

void F_6900C(Obj *p)
{
    F_1FC0();
    F_213C();
    F_2610(p->x, p->y, p->z);
    if (g->mode >= 12 && g->mode <= 13) {
        F_2430(p->b);
        F_23B0(p->a);
        F_24B0(p->c);
    } else {
        F_24B0(p->c);
        F_2430(p->b);
        F_23B0(p->a);
    }
    F_20D4(p);
    if (g->mode == 4 && (p->flags & 0x800)) {
        F_20D4(&D_4730A0[g->id * 0xA0]);
        F_224C0(&D_473048[g->id * 0xA0]);
    }
    F_201C();
}
