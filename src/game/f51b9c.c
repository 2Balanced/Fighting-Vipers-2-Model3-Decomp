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
extern void F_1FC0(void), F_201C(void);
extern void F_20D4(float *);
extern void F_2610(float, float, float);
extern void F_51D88(Node *, float);
extern void F_81F4(short), F_8238(short);

void F_51B9C(Node *n, Joint *j, float t)
{
    Joint *q;

    F_1FC0();
    F_51D88(n, t);
    F_20D4(n->p74);
    F_1FC0();
    q = &j[1];
    n = n->p78;
    F_2610(q->x, q->y, q->z);
    F_81F4(n->s6E = D_580DF4);
    F_20D4(n->p74);
    n = n->pA0;
    F_201C();
    F_1FC0();
    q = &j[2];
    n = n->p7C;
    F_2610(q->x, q->y, q->z);
    F_8238(n->s70 = D_580DD8);
    F_20D4(n->p74);
    n = n->pA0;
    F_201C();
    F_1FC0();
    q = &j[3];
    n = n->p80;
    F_2610(q->x, q->y, q->z);
    F_51D88(n, t);
    F_20D4(n->p74);
    F_201C();
    F_201C();
}
