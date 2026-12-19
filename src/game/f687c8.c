/* FUNC 0x687C8 0x64 */
typedef struct {
    int flags;
    char pad[0x6C];
} Item;

typedef struct {
    char pad[0xB8];
    unsigned char idx;
    char pad2[0xF48 - 0xB9];
    char buf[0x54];
    Item items[24];
} Globals;

register Globals *g asm("r14");

extern void *D_862A4[];
extern void F_68248(int, char *, void *);

void F_687C8(void)
{
    signed char i;
    Item *p;

    F_68248(0x18, g->buf, D_862A4[g->idx]);
    i = 0;
    p = g->items;
    do {
        p->flags |= 7;
        p++;
    } while (++i < 24);
}
