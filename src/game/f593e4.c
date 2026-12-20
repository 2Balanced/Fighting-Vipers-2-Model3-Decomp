/* FUNC 0x593E4 0xD4 */
/* DATA 0x2765D4 */
typedef struct {
    short type;            /* 0x00: 0-3, 4 ends the list */
    short index;           /* 0x02 */
    float body[6];         /* 0x04 */
} Rec;                     /* 0x1C */

extern void mtx_push(void);
extern void mtx_load(void *);
extern void mtx_pop(void);
extern void F_594B8(void *);
extern void F_59524(void *);
extern void F_595A8(void *);
extern void F_59624(void *);

/* Debugging: the shapes drawn on the fighter's chest, a ball (kind 0) and cylinders along Z, X and
   Y (1 to 3); kind 4 ends the list. */
Rec D_2765D4[] = {
    {0, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {0, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {1, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {2, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {3, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {4},
};

void F_593E4(char *arg)
{
    char *base = arg + 0x6338;
    Rec *r;

    mtx_push();
    for (r = D_2765D4; r->type != 4; r++) {
        mtx_load(base + r->index * 0x30);
        switch (r->type) {
        case 0: F_594B8(r->body); break;
        case 1: F_59624(r->body); break;
        case 2: F_59524(r->body); break;
        case 3: F_595A8(r->body); break;
        }
    }
    mtx_pop();
}
