/* FUNC 0x396F4 0xA8 */
typedef struct {
    char pad0[0x04];
    int val;               /* 0x04 */
    void (*fn)(void);      /* 0x08 */
    char pad1[0x12];
    unsigned char type;    /* 0x1e */
} Entry;

typedef struct {
    char pad0[0x04];
    int next;              /* 0x04 */
    char pad1[0x14];
    Entry *entries;        /* 0x1c */
    char pad2[0x06];
    unsigned short count;  /* 0x26 */
    char pad3[0x04];
    unsigned char b2c;     /* 0x2c */
    unsigned char b2d;     /* 0x2d */
} Obj;

extern Obj *D_79F58[];
extern int F_3979C(int, int);

void F_396F4(int idx)
{
    Obj *a, *b;
    Entry *e;
    int n, v;

    if (idx == -1)
        return;
    a = D_79F58[idx];
    if (a->next != 0)
        b = D_79F58[a->next];
    else
        b = a;
    n = b->count;
    e = b->entries + (a->b2d + a->b2c);
    v = e->val;
    if (n == 0)
        return;
    if (v != 0)
        F_3979C(idx, v);
    else if (e->fn != 0 && e->type == 0x10)
        e->fn();
}
