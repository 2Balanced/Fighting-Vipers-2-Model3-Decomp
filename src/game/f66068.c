/* FUNC 0x66068 0x3E8 */
/* RODATA 0xB1E38 */
typedef struct {
    char pad0[0xE2];
    unsigned char bE2;             /* 0xE2 */
} Obj;

extern Obj *D_7515C;
extern unsigned char D_2797A8;
extern int D_581738, D_581950;
extern void mtx_push(void), mtx_pop(void), pmg_push_state(void), pmg_pop_state(void);
extern void mtx_translate(float, float, float), mtx_set_translate(float, float, float);
extern void mtx_turn_y(short);
extern void pmg_draw_model(int);
extern void F_679C0(float), F_67A08(float, float);

void F_66068(void)
{
    float lx, ly, lz;

    pmg_push_state();
    F_679C0(1.0f);
    F_67A08(1.0f, 1.0f);
    lx = 0.4697f;
    ly = -0.4839f;
    lz = 0.7205f;
    if (D_2797A8 | (D_581738 & 0x20000000)) {
        if (D_581950 & 1) {
            mtx_push();
            mtx_set_translate(-12.0f, 2.5f, 9.0f);
            mtx_turn_y(0x71C7);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else {
            pmg_draw_model(0x6BE);
        }
        if (D_581950 & 2) {
            mtx_push();
            mtx_set_translate(-3.4f, 2.5f, 10.7f);
            mtx_turn_y(0x6000);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else if (D_7515C->bE2 != 3) {
            pmg_draw_model(0x6BF);
        }
        if (D_581950 & 4) {
            mtx_push();
            mtx_set_translate(5.0f, 2.5f, 14.1f);
            mtx_turn_y(0x4E38);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else if (D_7515C->bE2 != 3) {
            pmg_draw_model(0x6BC);
        }
    }
    lx = 0.011f;
    ly = -0.4512f;
    lz = -0.8923f;
    if (D_581950 & 8) {
        mtx_push();
        mtx_set_translate(18.4f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (D_7515C->bE2 != 3) {
        pmg_draw_model(0x6BD);
    }
    if (D_581950 & 0x10) {
        mtx_push();
        mtx_set_translate(35.9f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (D_7515C->bE2 != 3) {
        pmg_draw_model(0x6C0);
    }
    if (D_581950 & 0x20) {
        mtx_push();
        mtx_set_translate(53.4f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (D_7515C->bE2 != 3) {
        pmg_draw_model(0x6C1);
    }
    pmg_pop_state();
}
