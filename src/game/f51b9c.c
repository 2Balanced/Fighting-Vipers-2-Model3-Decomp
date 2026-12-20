/* FUNC 0x51B9C 0x110 */
typedef struct {
    char pad0[0x10];
    float x, y, z;                 /* 0x10 */
    char pad1C[0x3C - 0x1C];
} Joint;                           /* 0x3C */

typedef struct Node {
    char pad0[0x6E];
    short s6E, s70;                /* 0x6E */
    char pad72[2];
    float *p74;                    /* 0x74 */
    struct Node *p78, *p7C, *p80;  /* 0x78 */
    char pad84[0xA0 - 0x84];
    struct Node *pA0;              /* 0xA0 */
} Node;

extern short D_580DD8, D_580DF4;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_store(float *);
extern void mtx_translate(float, float, float);
extern void F_51D88(Node *, float);
extern void mtx_turn_y(short), mtx_turn_z(short);

void F_51B9C(Node *n, Joint *j, float t)
{
    Joint *q;

    mtx_push();
    F_51D88(n, t);
    mtx_store(n->p74);
    mtx_push();
    q = &j[1];
    n = n->p78;
    mtx_translate(q->x, q->y, q->z);
    mtx_turn_y(n->s6E = D_580DF4);
    mtx_store(n->p74);
    n = n->pA0;
    mtx_pop();
    mtx_push();
    q = &j[2];
    n = n->p7C;
    mtx_translate(q->x, q->y, q->z);
    mtx_turn_z(n->s70 = D_580DD8);
    mtx_store(n->p74);
    n = n->pA0;
    mtx_pop();
    mtx_push();
    q = &j[3];
    n = n->p80;
    mtx_translate(q->x, q->y, q->z);
    F_51D88(n, t);
    mtx_store(n->p74);
    mtx_pop();
    mtx_pop();
}
