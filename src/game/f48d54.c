/* FUNC 0x48D54 0x3C */
typedef struct {
    char pad[0x4B];
    unsigned char b;      /* 0x4B */
    char pad2[0x16E];
    unsigned char c;      /* 0x1BA */
} G;
register G *g asm("r14");
extern int F_43CBC(int);

void F_48D54(void)
{
    unsigned char v = g->b;

    if (F_43CBC(v))
        g->c = v;
}
