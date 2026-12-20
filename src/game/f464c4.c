/* FUNC 0x464C4 0x2E4 */
/* RODATA 0xA16A0 */
/* DATA 0x27491C */
typedef struct {
    char pad0[0x44];
    float f44, f48;                /* 0x44 */
    float f4C, f50;                /* 0x4C */
    float f54, f58;                /* 0x54 */
    char pad5C[0xA8 - 0x5C];
    float fA8;                     /* 0xA8 */
    char padAC[0xCC - 0xAC];
    int wCC;                       /* 0xCC */
    short sD0, sD2;                /* 0xD0 */
    char padD4[2];
    unsigned char bD6;             /* 0xD6 */
} Obj;

typedef struct {
    char pad0[0x6C];
    unsigned int w6C;              /* 0x6C */
    char pad70[0x90 - 0x70];
    float f90, f94, f98, f9C;      /* 0x90 */
    char padA0[0x1AE - 0xA0];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0xE30 - 0x1B0];
    float fE30, fE34;              /* 0xE30 */
    char padE38[0xE9C - 0xE38];
    int wE9C;                      /* 0xE9C */
    char padEA0[0xEB4 - 0xEA0];
    int wEB4;                      /* 0xEB4 */
    char padEB8[0x1AA0 - 0xEB8];
    unsigned int w1AA0;            /* 0x1AA0 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char D_A1A28[];
extern float D_274A00;
extern int D_27496C, D_274970, D_274978, D_274984, D_274990;
extern int atan2_angle(float, float);
extern float cos_angle(int), sin_angle(int);

float D_27491C = 1.5;
float D_274920 = 0.23;
float D_274924 = 0.7;

void F_464C4(void)
{
    unsigned int f1 = g->w6C;
    unsigned int f2 = g2->w6C;
    unsigned int o1 = g->w1AA0;
    unsigned int o2 = g2->w1AA0;
    unsigned int all = f1 | f2;
    int one;
    int state;
    short ang;
    float x, z, lim;

    if (((f1 & 0x8080000) && !(f2 & 0x8080000)) || (!(f1 & 0x8080000) && (f2 & 0x8080000)))
        one = 1;
    else
        one = 0;
    if (((f1 & 0x8080000) && !(o1 & 0x8080000)) || ((f2 & 0x8080000) && !(o2 & 0x8080000))) {
        cur->f4C = cur->f44;
        cur->f50 = cur->f48;
    }
    cur->bD6 = 0;
    cur->wCC = D_274990;
    g->wEB4 = g->wE9C & D_A1A28[(g->s1AE >> 12) & 0xF];
    g2->wEB4 = g2->wE9C & D_A1A28[(g2->s1AE >> 12) & 0xF];
    x = g->f94 - g2->f94;
    z = g->f9C - g2->f9C;
    ang = atan2_angle(-z, x);
    x = sin_angle(ang);
    state = 1;
    z = -cos_angle(ang);
    cur->sD2 = ang;
    if (one) {
        if ((all & 0x80000) || ((all & 0x8000000) && g->f90 > D_274920)) {
            if ((g->wEB4 | g2->wEB4) == 0) {
                float a = g->fE30 < D_274924 ? g->fE30 : D_274924;
                float b = g2->fE30 < D_274924 ? g2->fE30 : D_274924;

                if ((all & 0x8000) || g->fE34 > b || g2->fE34 > a) {
                    float p = cur->f4C;
                    float q = cur->f50;
                    float d = p * x + q * z;

                    cur->fA8 = d;
                    if (d < 0.0) {
                        cur->wCC = D_274984;
                        x = -p;
                        z = -q;
                        state = 2;
                    } else {
                        x = p;
                        z = q;
                    }
                }
            }
        }
    }
    cur->f54 = x;
    cur->f58 = z;
    if (state == 1) {
        if (g->wEB4 != 0 || g2->wEB4 != 0)
            lim = D_27491C;
        else
            lim = D_274A00 + 0.1;
        if (g->f90 < lim) {
            cur->wCC = D_27496C;
            state = 0;
        }
        if (all & 0x40000) {
            cur->wCC = D_274970;
            state = 0;
        }
        if (all & 0x3000) {
            cur->wCC = D_274978;
            state = 1;
        }
    }
    if (state != 0) {
        cur->f44 = cur->f54;
        cur->f48 = cur->f58;
        cur->bD6 = 1;
        cur->sD0 = atan2_angle(-cur->f48, cur->f44);
    }
}
