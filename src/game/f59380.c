/* FUNC 0x59380 0x64 */
typedef struct {
    float a;                 /* 0x00 */
    float b;                 /* 0x04 */
    float c;                 /* 0x08 */
    float d;                 /* 0x0C */
    float e;                 /* 0x10 */
    float f;                 /* 0x14 */
    float g;                 /* 0x18 */
    unsigned short h;        /* 0x1C */
    unsigned short i;        /* 0x1E */
} Src;

typedef struct {
    char pad0[0x54];
    float a;                 /* 0x54 */
    float b;                 /* 0x58 */
    float c;                 /* 0x5C */
    char pad1[0x64 - 0x60];
    float d;                 /* 0x64 */
    float e;                 /* 0x68 */
    float f;                 /* 0x6C */
    unsigned short g;        /* 0x70 */
    unsigned short h;        /* 0x72 */
    float i;                 /* 0x74 */
} Dst;

extern Src D_110FB8[];
extern Dst *D_75130;

/* Sets the wind block from entry i of a table. The entry is indexed again for each field: with a pointer to
   it the index would be computed first. */
void F_59380(int i)
{
    Src *t = D_110FB8;
    Dst *d = D_75130;

    d->i = t[i & 0xFF].a;
    d->a = t[i & 0xFF].b;
    d->b = t[i & 0xFF].c;
    d->c = t[i & 0xFF].d;
    d->d = t[i & 0xFF].e;
    d->e = t[i & 0xFF].f;
    d->f = t[i & 0xFF].g;
    d->g = t[i & 0xFF].h;
    d->h = t[i & 0xFF].i;
}
