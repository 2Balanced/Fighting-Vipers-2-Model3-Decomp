/* FUNC 0x3F68C 0x68 */
extern void pads_init(void);
extern unsigned char D_5809EC[], D_580A02[];

/* Sets after how many frames (a) and how often (b) a held button repeats. */
void pads_set_repeat(int a, int b)
{
    unsigned char *p = &D_5809EC;
    unsigned char *q = &D_580A02;

    pads_init();
    p[0] = a;
    q[0] = a;
    p[1] = b;
    q[1] = b;
}
