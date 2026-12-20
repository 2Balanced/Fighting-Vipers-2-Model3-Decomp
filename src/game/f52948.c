/* FUNC 0x52948 0xC8 */
typedef struct {
    char pad[0x10];
    float x, y, z;
} Sub;

typedef struct {
    char pad[0x7BC];
    Sub a;                              /* 0x7BC */
    char pad2[0x20];
    Sub b;                              /* 0x7F8 */
} S2;

typedef struct Node {
    char pad0[0x60];
    float f60, f64, f68;                /* 0x60 */
    unsigned short s6C, s6E, s70;       /* 0x6C */
    int i74;                            /* 0x74 */
    struct Node *next;                  /* 0x78 */
} Node;

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_turn_z(unsigned short);
extern void mtx_turn_y(unsigned short);
extern void mtx_turn_x(unsigned short);
extern void mtx_store(int);
extern void mtx_pop(void);

void F_52948(Node *node, S2 *s2)
{
    Sub *v;

    mtx_push();
    v = &s2->a;
    mtx_translate(v->x, v->y, v->z);
    mtx_translate(node->f60, node->f64, node->f68);
    mtx_turn_z(node->s70);
    mtx_turn_y(node->s6E);
    mtx_turn_x(node->s6C);
    mtx_store(node->i74);
    v = &s2->b;
    node = node->next;
    mtx_translate(v->x, v->y, v->z);
    mtx_turn_z(node->s70);
    mtx_turn_y(node->s6E);
    mtx_turn_x(node->s6C);
    mtx_store(node->i74);
    mtx_pop();
}
