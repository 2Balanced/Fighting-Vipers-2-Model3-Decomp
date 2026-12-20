/* FUNC 0x68BF8 0x318 */
/* RODATA 0xB21F0 */
typedef struct {
    char pad0[0x30];
    float f30, f34, f38;           /* 0x30 */
    float f3C, f40, f44;           /* 0x3C */
    float f48, f4C, f50;           /* 0x48 */
    int w54;                       /* 0x54 */
    char pad58[0x6E - 0x58];
    short s6E;                     /* 0x6E */
} Part;                            /* 0x70 */

typedef struct {
    char pad0[0xE90];
    int wE90;                      /* 0xE90 */
} Player;

register Player *g asm("r14");

extern float D_5813E8, D_5817F4, D_5813F8, D_581400;
extern unsigned char D_581452;
extern float F_44860(float, float);
extern void sound_play_game(int);

void F_68BF8(Part *p)
{
    int f = p->w54;
    float x = p->f30;
    float y = p->f34;
    float z = p->f38;
    float vx = p->f3C;
    float vy = p->f40;
    float vz = p->f44;
    float h = p->f48 + F_44860(x, z);
    float lim, k;
    short n;

    if (!(f & 1))
        return;
    if ((f & 6) == 6)
        return;
    if (f & 2) {
        y = h;
    } else {
        vy -= D_5813E8 * D_5817F4;
        x += vx;
        y += vy;
        z += vz;
        if (y < h && vy < 0.0) {
            vy *= -(2.0 / p->f50 * 0.2 + 0.3);
            y = h;
            n = p->s6E;
            n++;
            p->s6E = n;
            if ((float)__builtin_fabs(vy) < 0.001 || n > 6 || D_581452 == 3) {
                vx = vy = vz = 0;
                p->w54 = f | 2;
            } else {
                vx *= 0.8;
                vz *= 0.8;
            }
            if (n == 1)
                sound_play_game(0xA02E03);
        }
    }
    lim = D_5813F8 - p->f4C;
    k = -0.4f;
    if (!(f & 8)) {
        if ((float)__builtin_fabs(x) > lim) {
            if (y < D_581400) {
                if (x < 0) {
                    if (!(g->wE90 & 8)) {
                        vx *= k;
                        x = -lim;
                    }
                } else {
                    if (!(g->wE90 & 2)) {
                        vx *= k;
                        x = lim;
                    }
                }
            } else {
                f |= 8;
                p->w54 = f;
            }
        }
        if (!(f & 8)) {
            if ((float)__builtin_fabs(z) > lim) {
                if (y < D_581400) {
                    if (z < 0) {
                        if (!(g->wE90 & 1)) {
                            vz *= k;
                            z = -lim;
                        }
                    } else {
                        if (!(g->wE90 & 4)) {
                            vz *= k;
                            z = lim;
                        }
                    }
                } else {
                    f |= 8;
                    p->w54 = f;
                }
            }
        }
    }
    p->f30 = x;
    p->f34 = y;
    p->f38 = z;
    p->f3C = vx;
    p->f40 = vy;
    p->f44 = vz;
}
