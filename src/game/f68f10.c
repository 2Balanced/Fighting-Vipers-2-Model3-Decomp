/* FUNC 0x68F10 0xFC */
typedef struct {
    char pad0[0x3C];
    float f3C;                    /* 0x3C */
    float f40;                    /* 0x40 */
    float f44;                    /* 0x44 */
    char pad1[0x54 - 0x48];
    int flags;                    /* 0x54 */
    char pad2[0x60 - 0x58];
    short s60;                    /* 0x60 */
    short s62;                    /* 0x62 */
    short s64;                    /* 0x64 */
    short s66;                    /* 0x66 */
    short s68;                    /* 0x68 */
    short s6A;                    /* 0x6A */
    short s6C;                    /* 0x6C */
} Obj;

typedef struct {
    char pad[0xB8];
    unsigned char bB8;            /* 0xB8 */
} Globals;

register Globals *g asm("r14");

extern float length2(float, float);
extern int atan2_angle(float, float);

void F_68F10(Obj *p)
{
    short x, y, z, d;
    int flags;

    flags = p->flags;
    if (flags & 2) {
        if (flags & 0x100)
            x = p->s66;
        else
            x = p->s60;
        if (flags & 0x200)
            y = p->s68;
        else
            y = p->s62;
        if (flags & 0x400)
            z = p->s6A;
        else
            z = p->s60;
    } else {
        x = p->s60;
        y = p->s62;
        z = p->s64;
        d = p->s6C;
        if (flags & 0x20)
            x += d;
        if (flags & 0x40)
            y += d;
        if (flags & 0x80)
            z += d;
        if (g->bB8 == 12 || g->bB8 == 13)
            x = atan2_angle(length2(p->f3C, p->f44), -p->f40);
    }
    p->s60 = x;
    p->s62 = y;
    p->s64 = z;
}
