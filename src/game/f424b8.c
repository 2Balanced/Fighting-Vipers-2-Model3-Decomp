/* FUNC 0x424B8 0x28 */
typedef struct {
    char pad0[0x5DD0];
    unsigned char f5dd0;    /* 0x5DD0 */
    unsigned char f5dd1;    /* 0x5DD1 */
} Globals;

register Globals *g asm("r14");

void F_424B8(void *a, void *b, char **c)
{
    char *q = *c;

    g->f5dd1 = q[4];
    g->f5dd0 |= q[3];
    q += 8;                 /* not *c = q + 8: that swaps r9 and r11 */
    *c = q;
}
