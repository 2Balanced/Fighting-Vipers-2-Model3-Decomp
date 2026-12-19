/* FUNC 0x41D7C 0x34 */
typedef struct {
    char pad[3];
    unsigned char flag;   /* 0x03 */
} Item;

typedef struct {
    char pad[0x5DF8];
    unsigned int field;   /* 0x5DF8 */
} G;
register G *g asm("r14");

void F_41D7C(int a, int b, Item **pp)
{
    Item *it = *pp;

    if (it->flag == 0)
        g->field |= 1;
    else
        g->field &= ~1;
    it = it + 1;
    *pp = it;
}
