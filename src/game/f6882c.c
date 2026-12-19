/* FUNC 0x6882C 0xA0 */
extern void F_687C8(void);
extern void F_68248(signed char, char *, void *);
extern void *D_862A4[];
extern int D_58FD4C;

typedef struct {
    char pad[0xB8];
    unsigned char idx;        /* 0xB8 */
    char pad2[0xF44 - 0xB9];
    int f44;                  /* 0xF44 */
    char buf[0x54];           /* 0xF48 */
} Globals;

register Globals *g asm("r14");

void F_6882C(void)
{
    int m;
    char *p;
    void *q;

    if (D_58FD4C & 0x40000) {
        F_687C8();
        return;
    }
    p = g->buf;
    q = D_862A4[g->idx];
    if (g->f44 & 4) {
        if (g->f44 & 8)
            return;
        m = 0xa;
        q += 0x38;
        p += 0x460;
    } else {
        m = 0x18;
        if (g->f44 & 8)
            m = 0xe;
    }
    F_68248(m, p, q);
}
