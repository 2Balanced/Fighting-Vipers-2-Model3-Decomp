/* FUNC 0x416E4 0x88 */
typedef struct Node {
    short key;
    unsigned char type;
    struct Node *next;
} Node;

typedef struct {
    char pad[0x128];
    Node *next;
} Globals;

register Globals *g asm("r14");

extern void (*D_2747C4[])(int, int, Node **);

void F_416E4(short k)
{
    Node *p = g->next;

    while (p != 0 && k >= p->key)
        D_2747C4[p->type](k, p->key, &p);
    g->next = p;
}
