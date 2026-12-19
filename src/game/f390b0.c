/* FUNC 0x390B0 0x78 */
typedef struct {
    int a;              /* 0x00 */
    int b;              /* 0x04 */
    char pad8[3];
    unsigned char c;    /* 0x0B */
    char padc[0x0C];
} Src;                  /* 0x18 */

typedef struct {
    int a;              /* 0x00 */
    int b;              /* 0x04 */
    unsigned char c;    /* 0x08 */
    char pad9[0x27];
    int z[5];           /* 0x30 */
} Dst;

extern int D_75164;
register Dst *cur asm("r12");   /* current object, kept in r12 */
extern Dst *D_75108[];
extern Src D_8CEF0[];

void F_390B0(void)
{
    Dst **pp = D_75108;
    Src *s = D_8CEF0;
    int i, n = D_75164;
    int zero = 0;

    for (i = 0; i < n; i++, s++, pp++) {
        cur = *pp;
        cur->a = s->a;
        cur->b = s->b;
        cur->c = s->c;
        cur->z[0] = zero;
        cur->z[1] = zero;
        cur->z[2] = zero;
        cur->z[3] = zero;
        cur->z[4] = zero;
    }
}
