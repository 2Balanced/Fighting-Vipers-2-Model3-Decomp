/* FUNC 0x58E14 0x4A4 */
typedef struct {
    char pad0[0x28];
    short s28;                     /* 0x28 */
    char pad2A[0x58 - 0x2A];
    float m58[12];                 /* 0x58 */
    char pad88[0xA0 - 0x88];
} Chain;                           /* 0xA0 */

typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF44 - 0xB9];
    int wF44;                      /* 0xF44 */
    char padF48[0x6338 - 0xF48];
    float m6338[28][12];           /* 0x6338 */
} Player;

typedef struct {
    int w0;                        /* 0x0 */
} Flags;

register Player *g asm("r14");

extern Chain D_471C48[2][16];
extern Flags *D_75140;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_load(float *);
extern void F_593E4(Player *);
extern void pmg_draw_node_matrix(), F_67B18();

void F_58E14(void)
{
    signed char no;
    int i;

    mtx_push();
    mtx_identity();
    no = g->b8;
    switch (g->bB8) {
    case 1:
        if (D_471C48[no][0].s28 != 0) {
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][0]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][1]);
        }
        break;
    case 2:
        if (D_471C48[no][0].s28 != 0) {
            for (i = 0; i < 3; i++) {
                F_67B18(-1, no * 8, -1);
                pmg_draw_node_matrix(&D_471C48[no][i]);
            }
        }
        break;
    case 11:
        if (D_471C48[no][0].s28 != 0) {
            for (i = 1; i < 3; i++) {
                F_67B18(-1, no * 8, -1);
                pmg_draw_node_matrix(&D_471C48[no][i]);
            }
        }
        if (!(g->wF44 & 4)) {
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][0]);
            mtx_load(g->m6338[10]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][3]);
            mtx_load(g->m6338[6]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][4]);
            mtx_load(g->m6338[11]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][5]);
            mtx_load(g->m6338[7]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][6]);
        }
        if (!(g->wF44 & 8)) {
            mtx_load(g->m6338[21]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][7]);
            mtx_load(g->m6338[16]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][8]);
        }
        break;
    case 3:
        if (D_471C48[no][0].s28 != 0) {
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][0]);
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][1]);
        }
        break;
    case 0:
        if (g->wF44 & 4) {
            if (D_471C48[no][0].s28 != 0)
                F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][0]);
        }
        break;
    case 6:
        if (D_471C48[no][0].s28 != 0) {
            F_67B18(-1, no * 8, -1);
            pmg_draw_node_matrix(&D_471C48[no][0]);
            if (!(g->wF44 & 8)) {
                F_67B18(-1, no * 8, -1);
                pmg_draw_node_matrix(&D_471C48[no][1]);
            }
        }
        break;
    case 4:
        if (!(g->wF44 & 4)) {
            for (i = 0; i < 2; i++) {
                mtx_load(D_471C48[no][i].m58);
                F_67B18(-1, no * 8, -1);
                pmg_draw_node_matrix(&D_471C48[no][i]);
            }
        }
        break;
    }
    if (D_75140->w0 & 0x40000000)
        F_593E4(g);
    mtx_pop();
}
