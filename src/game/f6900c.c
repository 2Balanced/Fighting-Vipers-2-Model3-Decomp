/* FUNC 0x6900C 0xE4 */
typedef struct {
    char pad0[0x30];
    float x;                        /* 0x30 */
    float y;                        /* 0x34 */
    float z;                        /* 0x38 */
    char pad3c[0x54 - 0x3C];
    int flags;                      /* 0x54 */
    char pad58[0x60 - 0x58];
    unsigned short a;               /* 0x60 */
    unsigned short b;               /* 0x62 */
    unsigned short c;               /* 0x64 */
} Obj;

typedef struct {
    char pad0[8];
    signed char id;                 /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char mode;             /* 0xB8 */
} Globals;

register Globals *g asm("r14");

extern char D_4730A0[];
extern char D_473048[];

extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void mtx_rot_z_back(int);
extern void mtx_store(void *);
extern int ramobj_add();
extern void mtx_pop(void);

void F_6900C(Obj *p)
{
    mtx_push();
    mtx_identity();
    mtx_translate(p->x, p->y, p->z);
    if (g->mode >= 12 && g->mode <= 13) {
        mtx_rot_y_back(p->b);
        mtx_rot_x_back(p->a);
        mtx_rot_z_back(p->c);
    } else {
        mtx_rot_z_back(p->c);
        mtx_rot_y_back(p->b);
        mtx_rot_x_back(p->a);
    }
    mtx_store(p);
    if (g->mode == 4 && (p->flags & 0x800)) {
        mtx_store(&D_4730A0[g->id * 0xA0]);
        ramobj_add(&D_473048[g->id * 0xA0]);
    }
    mtx_pop();
}
