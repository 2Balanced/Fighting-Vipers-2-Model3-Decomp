/* FUNC 0x64474 0x90 */
typedef struct {
    unsigned short id;
} Item;

typedef struct {
    char pad[0x6A];
    short sel;
} Cur;

register Cur *cur asm("r12");

extern unsigned char D_580F00;
extern int F_6475C(Item *);
extern int F_64504(unsigned short, Item *);

int F_64474(Item **table, short n)
{
    int v;
    short r;
    Item *e;

    v = F_6475C(table) & 0xFF;
    r = v % n;

    if (D_580F00 & 0x80) {
        if (r >= n)
            for (;;) ;
    } else {
        if (r >= n)
            r = 0;
    }

    cur->sel = r;
    e = table[r];
    return F_64504(e->id, e);
}
