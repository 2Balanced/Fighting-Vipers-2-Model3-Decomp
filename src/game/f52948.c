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

extern void F_1FC0(void);
extern void F_2610(float, float, float);
extern void F_8238(unsigned short);
extern void F_81F4(unsigned short);
extern void F_81B0(unsigned short);
extern void F_20D4(int);
extern void F_201C(void);

void F_52948(Node *node, S2 *s2)
{
    Sub *v;

    F_1FC0();
    v = &s2->a;
    F_2610(v->x, v->y, v->z);
    F_2610(node->f60, node->f64, node->f68);
    F_8238(node->s70);
    F_81F4(node->s6E);
    F_81B0(node->s6C);
    F_20D4(node->i74);
    v = &s2->b;
    node = node->next;
    F_2610(v->x, v->y, v->z);
    F_8238(node->s70);
    F_81F4(node->s6E);
    F_81B0(node->s6C);
    F_20D4(node->i74);
    F_201C();
}
