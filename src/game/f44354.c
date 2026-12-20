/* FUNC 0x44354 0x160 */
typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0x6078 - 0xB9];
    unsigned char b6078;           /* 0x6078 */
    char pad6079[0x607C - 0x6079];
    unsigned char b607C;           /* 0x607C */
    signed char b607D;             /* 0x607D */
} G;

register G *g asm("r14");

extern unsigned char random_hash(void);

void F_44354(void)
{
    int n = g->b607D;

    if (n != 0) {
        if ((g->b607D = n - 1) == 0) {
            if (g->b607C & 1) {
                if (g->b607C & 2)
                    g->b6078 = 3;
                else
                    g->b6078 = 0;
                g->b607C = 0;
                g->b607D = 0x40;
            }
        }
        return;
    }
    switch (g->bB8) {
    case 0:
    case 2:
    case 3:
    case 7:
    case 10:
    case 11:
        g->b607C = 0;
        if (g->b6078 != 0 && g->b6078 != 3)
            return;
        if (g->b6078 == 3)
            g->b607C |= 2;
        break;
    default:
        if (g->b6078 != 0)
            return;
        break;
    }
    if (!(random_hash() & 0x7F)) {
        g->b607C |= 1;
        g->b607D = 4;
        if (g->b607C & 2)
            g->b6078 = 4;
        else
            g->b6078 = 2;
    }
}
