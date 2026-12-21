/* FUNC 0x3F68C 0x68 */
extern void pads_init(void);
extern unsigned char pad_repeat_1[], pad_repeat_2[];

/* Sets after how many frames (a) and how often (b) a held button repeats. */
void pads_set_repeat(int a, int b)
{
    unsigned char *p = &pad_repeat_1;
    unsigned char *q = &pad_repeat_2;

    pads_init();
    p[0] = a;
    q[0] = a;
    p[1] = b;
    q[1] = b;
}
