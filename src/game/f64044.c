/* FUNC 0x64044 0xDC */
/* RODATA 0xB1A20 */
typedef struct {
    char pad0[0x4C];
    unsigned char b4C;
    char pad1[0x90 - 0x4D];
    float f90;
} G14;

typedef struct {
    char pad0[0x5E];
    unsigned short s5E;
    char pad1[0x1A2C - 0x60];
    unsigned short s1A2C;
    char pad2[0x1A75 - 0x1A2E];
    unsigned char b1A75;
} G15;

register G14 *g asm("r14");
register G15 *h asm("r15");

extern void F_64504(int, int);
extern void F_62FB8(void);
extern void F_62F50(int, int);
extern void F_64548(void);

void F_64044(int flags)
{
    short d;
    unsigned char v;

    if (flags & 0x4000) {
        v = h->b1A75;
        if (g->b4C != 0xf) {
            switch (v) {
            case 0:
            case 7:
                F_64504(0x299, 0);
                F_62FB8();
                break;
            case 2:
            case 5:
            case 6:
                d = h->s1A2C - h->s5E;
                if (d > 6 && g->f90 < 1.6) {
                    F_64504(0x2a1, 0);
                    F_62FB8();
                } else {
                    F_62F50(flags, 9);
                }
                break;
            case 1:
            case 3:
            case 4:
                F_62F50(flags, 9);
                break;
            }
            return;
        }
    }
    F_62FB8();
    F_64548();
}
