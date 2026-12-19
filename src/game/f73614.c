/* FUNC 0x73614 0x40 */
typedef struct {
    int id;                 /* 0x00: -1 = none */
    char pad0[0x23 - 4];
    unsigned char f23;      /* 0x23 */
} Src;

typedef struct {
    char pad0[8];
    unsigned char f8;       /* 0x08 */
    char pad1[0xB8 - 9];
    unsigned char fb8;      /* 0xB8 */
    unsigned char fb9;      /* 0xB9 */
} Dst;

extern void F_44138(int, Dst *);

void F_73614(Src *s, Dst *d)
{
    if (s->id != -1) {
        d->fb8 = s->f23;
        d->fb9 = 0;
        F_44138(d->f8, d);
    }
}
