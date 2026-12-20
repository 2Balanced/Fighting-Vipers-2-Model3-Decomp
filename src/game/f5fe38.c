/* FUNC 0x5FE38 0x34C */
/* RODATA 0xB1644 */
extern int *D_75108, *D_7510C;
extern unsigned short D_58140A;
extern unsigned char D_58FDAA;
extern signed char D_279668[];
extern void view_set_priority(int), pmg_new_node(void), mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int);
extern signed char fighter_at_cursor(signed char);

/* Draws the row of fighters, for each player the cursor with the fighter under it, and the seconds
   left. */
void draw_select(void)
{
    unsigned short digit[10] = { 0x122B, 0x123A, 0x1206, 0x1224, 0x126E, 0x127B, 0x124E, 0x125F, 0x1297, 0x12A1 };
    unsigned short model[12] = { 0x12A2, 0x1273, 0x12B8, 0x1226, 0x1260, 0x12BC, 0x12BA, 0x1240, 0x124F, 0, 0x1251, 0x1271 };
    float x[11] = { -2.5f, -2.0f, -1.5f, -1.0f, -0.5f, 0.0f, 0.5f, 1.0f, 1.5f, 2.0f, 2.5f };
    unsigned int t;
    unsigned short hi, lo;

    if ((*D_75108 | *D_7510C) & 1) {
        view_set_priority(3);
        pmg_new_node();
        mtx_push();
        t = D_58140A >> 6;
        hi = t / 10;
        mtx_identity();
        mtx_translate(-2.0f, 2.25f, -3.0f);
        pmg_draw_model(digit[hi]);
        lo = t % 10;
        mtx_translate(0.35f, 0, 0);
        pmg_draw_model(digit[lo]);
        mtx_identity();
        mtx_translate(0, -1.0f, -4.0f);
        pmg_draw_model(0x127D);
        if ((D_58FDAA & 1) && D_279668[0] <= 10) {
            mtx_identity();
            mtx_translate(x[D_279668[0]], -1.0f, -4.0f);
            pmg_draw_model(model[fighter_at_cursor(D_279668[0])]);
            pmg_draw_model(0x12C7);
            pmg_draw_model(0x127F);
        }
        if ((D_58FDAA & 2) && D_279668[1] <= 10) {
            mtx_identity();
            mtx_translate(x[D_279668[1]], -1.0f, -4.0f);
            pmg_draw_model(model[fighter_at_cursor(D_279668[1])]);
            pmg_draw_model(0x12C8);
            pmg_draw_model(0x1280);
        }
        if ((D_58FDAA & 1) && (D_58FDAA & 2) && D_279668[0] == D_279668[1] && D_279668[0] <= 10) {
            mtx_identity();
            mtx_translate(x[D_279668[0]], -1.0f, -4.0f);
            pmg_draw_model(0x1281);
        }
        mtx_pop();
    }
}
