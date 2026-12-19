/* FUNC 0x57310 0xE4 */
/* RODATA 0xB0E98 */
typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[0x1C - 0x4];
    float f1C;                     /* 0x1C */
    char pad20[0x24 - 0x20];
    float f24;                     /* 0x24 */
    char pad28[0x50 - 0x28];
    int w50;                       /* 0x50 */
    char pad54[0x94 - 0x54];
    float f94;                     /* 0x94 */
    char pad98[0x9C - 0x98];
    float f9C;                     /* 0x9C */
    char padA0[0xF8 - 0xA0];
    float fF8;                     /* 0xF8 */
    char padFC[0x100 - 0xFC];
    float f100;                    /* 0x100 */
    char pad104[0x5DFC - 0x104];
    int w5DFC;                     /* 0x5DFC */
} Obj;

extern unsigned char D_58FD9F;
extern int F_573F4(float, float);
extern int F_57448(float, float);

void F_57310(Obj *o)
{
    int st = 0xA00036C;
    float x, z;

    x = o->f94 + o->f1C * 2.0;
    z = o->f9C + o->f24 * 2.0;
    if (o->w0 & 8)
        return;
    if (F_573F4(x, z) >= 0) {
        if (D_58FD9F == 5) {
            o->f1C = 0.0f;
            o->f24 = 0.0f;
        } else {
            o->w50 = st;
            o->w0 |= 8;
            o->fF8 = 0.0f;
            o->f100 = 0.0f;
        }
    }
    o->w5DFC = F_57448(x, z);
}
