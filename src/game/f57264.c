/* FUNC 0x57264 0xAC */
extern void F_678AC();
extern void pmg_draw_node_matrix();
extern void F_67834(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_pop(void);

typedef struct {
    char pad[8];
    signed char b8;
} Cfg;

typedef struct {
    int value;
    char pad[0x34C];
} Item;

extern Item D_407368[][11];
extern char D_4065A8[][11][0xA0];

void F_57264(Cfg *c)
{
    int idx = c->b8;
    int i;

    F_678AC(2);
    F_67834();
    mtx_push();
    mtx_identity();
    for (i = 0; i < 11; i++)
        if (D_407368[idx][i].value)
            pmg_draw_node_matrix(D_4065A8[idx][i]);
    mtx_pop();
}
