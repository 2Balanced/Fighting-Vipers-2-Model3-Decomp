/* FUNC 0x554C8 0x1E0 */
/* RODATA 0xA25E8 */
/* DATA 0x274FE8 */
/* F_554C8 and F_555C8 (only reached through a pointer, so it has no symbol of
   its own): one file, their constant pools follow each other. */
typedef struct {
    char pad0[8];
    float f8;                      /* 0x8 */
} Obj;

typedef struct {
    char pad0[0x78];
    float f78;                     /* 0x78 */
} Params;

typedef struct {
    char pad0[0x5E];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[4];
    int w74;                       /* 0x74 */
    char pad78[0xE70 - 0x78];
    int wE70;                      /* 0xE70 */
    char padE74[0x19E0 - 0xE74];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A2C - 0x19E4];
    short s1A2C;                   /* 0x1A2C */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Params *D_75124;
extern float D_274FF0, D_275000, D_275004;

float D_274FE8 = 0.2;
float D_274FEC = 0.08;

void F_554C8(Obj *p, int mask, unsigned char *t)
{
    int a = g2->wE70;
    float v = p->f8;
    int f = g->w6C;
    float d;

    if (!(a & ~mask) && (a & mask) && !(f & 0x8080000)) {
        if (f & 0x800000)
            d = D_75124->f78 * D_274FE8;
        else
            d = D_75124->f78 * D_274FEC;
        if (g->w74 < 0 && !(g->w6C & 0x20000)) {
            v -= d;
            if (v < -D_275004)
                v = -D_275004;
        } else {
            v += d;
            if (v > D_275004)
                v = D_275004;
        }
        *t = 4;
    } else {
        if (*t != 0) {
            --*t;
            return;
        }
        if ((float)__builtin_fabs(v) < 0.001)
            v = 0;
        else
            v *= D_274FF0;
    }
    p->f8 = v;
}

void F_555C8(Obj *p, int mask, unsigned char *t)
{
    int a = g2->wE70;
    float v = p->f8;
    int f = g->w6C;

    if (!(a & ~mask) && (a & mask) && !(f & 0x80A0000)) {
        if ((g->w19E0 & 0x800000) && g->s5E >= g->s1A2C) {
            v = 0;
            *t = 0;
        } else {
            v += D_75124->f78 * D_274FEC;
            if (v > D_275000)
                v = D_275000;
            *t = 4;
        }
    } else {
        if (*t != 0) {
            --*t;
            return;
        }
        if ((float)__builtin_fabs(v) < 0.001)
            v = 0;
        else
            v *= D_274FF0;
    }
    p->f8 = v;
}
