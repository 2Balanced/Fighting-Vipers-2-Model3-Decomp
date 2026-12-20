/* FUNC 0x693E8 0x18C */
typedef struct {
    short *a;
    short *b;
} Ent;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0x19C9 - 0xB9];
    unsigned char b19C9;           /* 0x19C9 */
    signed char b19CA;             /* 0x19CA */
    char pad19CB;
    float x, y, z;                 /* 0x19CC */
} Player;

register Player *g asm("r14");

extern unsigned char D_581452, D_58FDA3;
extern int D_591D14;
extern Ent *D_872C8[];
extern void mtx_push(void), mtx_pop(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_y_back(int), pmg_draw_model(int);

void F_693E8(void)
{
    float x, y, z;
    short a, b, id;
    short n;
    signed char i;

    if (D_581452 == 3 && D_58FDA3 > 3)
        return;
    if (g->b19C9 == 0)
        return;
    i = g->b19CA;
    a = D_872C8[g->b8]->a[i];
    b = D_872C8[g->b8]->b[i];
    x = g->x;
    y = g->y;
    z = g->z;
    mtx_push();
    mtx_translate(x, y, z);
    n = 2;
    while ((unsigned int)n-- > 0) {
        if (n & 1)
            id = a;
        else
            id = b;
        mtx_push();
        mtx_rot_y_back(n * 0x7FF8);
        pmg_draw_model(id);
        mtx_pop();
    }
    mtx_pop();
    if (!(D_591D14 & 0x4000000) && (g->w0 & 0x10000)) {
        i++;
        if (i > 0x3F) {
            g->b19CA = 0;
            g->b19C9 = 0;
        } else {
            if (g->bB8 != 9) {
                if (i <= 0x1F)
                    i++;
            }
            g->b19CA = i;
        }
    }
}
