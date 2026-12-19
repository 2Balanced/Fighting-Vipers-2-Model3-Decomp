/* FUNC 0x6389C 0xB0 */
/* RODATA 0xB19F0 */
typedef struct {
    char pad[0x90];
    float f90;                          /* 0x90 */
    char pad2[0xB8 - 0x94];
    unsigned char bB8;                  /* 0xB8 */
} Globals;

typedef struct {
    char pad[0x5E];
    short s5E;                          /* 0x5E */
    char pad2[0x1A2E - 0x60];
    short s1A2E;                        /* 0x1A2E */
} Globals2;

typedef struct {
    char pad[0x5C];
    int w5C;                            /* 0x5C */
    char pad1[0x90 - 0x60];
    unsigned char b90;                  /* 0x90 */
    char pad2[0xA8 - 0x91];
    unsigned char bA8;                  /* 0xA8 */
} Obj;

typedef struct {
    int a;                              /* 0x0 */
    char pad[2];                        /* 0x4 */
    short b;                            /* 0x6 */
} Rec;

register Globals *g asm("r14");
register Globals2 *g2 asm("r15");
register Obj *cur asm("r12");

extern Rec D_84978[];
extern int F_6475C(void);
extern void F_64474(int, short);
extern void F_64504(int, int);
extern void F_62FB8(void);

void F_6389C(unsigned int flags)
{
    unsigned char r;

    if (g->f90 < 2.0 && (!(flags & 0x4000) || g2->s1A2E - g2->s5E > 15)) {
        r = F_6475C();
        if (r < cur->bA8) {
            F_64474(D_84978[g->bB8].a, D_84978[g->bB8].b);
            cur->w5C = 5;
            cur->b90 = 1;
            goto done;
        }
    }
    F_64504(0x295, 0);
    F_62FB8();
done:
    ;
}
