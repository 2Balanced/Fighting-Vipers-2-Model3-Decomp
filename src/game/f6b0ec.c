/* FUNC 0x6B0EC 0x58 */
/* RODATA 0xB2514 */
typedef struct {
    char pad0[0x0A];
    short a;                    /* 0x0A */
    short b;                    /* 0x0C */
    char pad1[0x02];            /* 0x0E */
    float c;                    /* 0x10 */
    float d;                    /* 0x14 */
    float e;                    /* 0x18 */
    char pad2[0xC6];            /* 0x1C */
    unsigned char f;            /* 0xE2 */
    char pad3[0x1B7];           /* 0xE3 */
    short g;                    /* 0x29A */
} SomeStruct;

extern SomeStruct *D_7515C;

void F_6B0EC(void)
{
    SomeStruct *p = D_7515C;

    p->a = 0;
    p->b = 0;
    p->g = 0x2000;
    p->f = 0x21;
    p->c = 0.0f;
    p->d = 2.0f;
    p->e = 15.0f;
}
