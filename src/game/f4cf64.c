/* FUNC 0x4CF64 0xF0 */
/* RODATA 0xA1D30 */
typedef struct {
    int a;                          /* 0x0 */
    char pad0[0x18];
    float f1c;                      /* 0x1C */
    float f20;                      /* 0x20 */
    float f24;                      /* 0x24 */
    char pad1[0x20];
    unsigned char b48;              /* 0x48 */
    unsigned char b49;              /* 0x49 */
    short s4a;                      /* 0x4A */
    int c4c;                        /* 0x4C */
    char pad2[0xC];
    unsigned short us5c;            /* 0x5C */
    char pad3[0xC];
    int d6c;                        /* 0x6C */
    char pad4[0xC];
    int w7c;                        /* 0x7C */
    char pad5[0x3A];
    unsigned char bBA;              /* 0xBA */
} G;

typedef struct {
    char pad[0x1AF4];
    int x;                          /* 0x1AF4 */
} H;

typedef struct {
    char pad[0x88];
    int a;                          /* 0x88 */
    char pad1[0x30];
    int y;                          /* 0xBC */
} P;

register G *g asm("r14");
register H *h asm("r15");

extern P *D_75124;
extern unsigned short *F_411CC(int, int);
extern void play_char_sound_noted(int);

void F_4CF64(void)
{
    if ((g->d6c & 0x40800000) == 0x800000) {
        if (g->a & 0x20000000) {
            P *p = D_75124;
            if ((h->x & 0x20000000) == 0 && (g->w7c & 0x2000) != 0 && (p->a + p->y) != 0) {
                unsigned short *q = F_411CC(g->us5c, 0x16);
                if (q) {
                    g->b48 = 0x26;
                    g->b49 = 0;
                    g->s4a = q[1] + 0x4000;
                }
            }
        } else {
            int v = g->d6c & 0x20000;
            if (v) {
                g->c4c = 0x0A000000;
                g->bBA = 4;
            } else {
                play_char_sound_noted(1);
                g->c4c = v;
                g->f1c = 0;
                g->f20 = 0;
                g->f24 = 0;
            }
        }
    }
}
