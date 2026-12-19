/* FUNC 0x601D0 0x204 */
/* RODATA 0xB16C8 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x14 - 4];
    float f14;                     /* 0x14 */
    char pad18[0xA8 - 0x18];
    float fA8;                     /* 0xA8 */
} P;

extern int D_2750B8;
extern P *D_7511C[2];
extern int *D_75108[2];
extern unsigned char D_58FDAA;
extern void F_440A0(signed char, float, float, float, short);

extern const float D_B1618[2];            /* -1, 1 */
extern const unsigned short D_B1620[2];   /* 0x4000, 0xC000 */
extern const int D_B1624[2];              /* 1, 2 */
extern const int D_B162C[2];              /* 8, 0x10 */

#define SIDE(n, p) \
    if (!(D_2750B8 & D_B1624[n]) && !(D_2750B8 & D_B162C[n]) && D_2750B8 >= 0) { \
        if (p->w0 & 1) { \
            p->f14 -= 0.5; \
            if (p->f14 <= p->fA8 + 0.0) \
                p->f14 = p->fA8 + 0.0; \
        } else if ((D_58FDAA & (1 << n)) || (*D_75108[n] & 2)) { \
            F_440A0(n, D_B1618[n], 8.0f, -1.5f, D_B1620[n]); \
            return; \
        } \
    } else \
        p->w0 &= ~1;

void F_601D0(void)
{
    P *p;

    p = D_7511C[0];
    SIDE(0, p)
    p = D_7511C[1];
    SIDE(1, p)
}
