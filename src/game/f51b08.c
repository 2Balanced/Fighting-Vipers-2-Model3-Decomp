/* FUNC 0x51B08 0x94 */
typedef struct {
    char pad0[0x10];
    float x;                        /* 0x10 */
    float y;                        /* 0x14 */
    float z;                        /* 0x18 */
} Sub;

typedef struct {
    char pad0[0x7BC];
    Sub a;                          /* 0x7BC */
    char pad1[0x7F8 - 0x7D8];
    Sub b;                          /* 0x7F8 */
} Struct2;

typedef struct Struct1 {
    char pad0[0x78];
    struct Struct1 *next;           /* 0x78 */
} Struct1;

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void F_51D88(Struct1 *, float);
extern void F_51CAC(Struct1 *, float);
extern void mtx_pop(void);

void F_51B08(Struct1 *s1, Struct2 *s2, float f)
{
    Sub *v;

    mtx_push();
    v = &s2->a;
    mtx_translate(v->x, v->y, v->z);
    F_51D88(s1, f);
    s1 = s1->next;
    v = &s2->b;
    mtx_translate(v->x, v->y, v->z);
    F_51CAC(s1, f);
    mtx_pop();
}
