/* FUNC 0x4B364 0x5C */
typedef struct {
    char pad0[0x4D];
    unsigned char mode;        /* 0x4D */
    char pad1[0x66 - 0x4E];
    short count;               /* 0x66 */
    char pad2[0x6038 - 0x68];
    short limit;               /* 0x6038 */
} G;

register G *g asm("r14");

extern void F_43E84(short);
extern void play_char_sound_noted(int);

void F_4B364(void)
{
    short n = g->count;
    short lim = g->limit >> 2;

    if (n > 0) {
        if (n <= lim)
            lim = n - 1;
        F_43E84(lim);
    }
    if (g->mode != 2)
        play_char_sound_noted(0);
}
