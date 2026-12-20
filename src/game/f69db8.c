/* FUNC 0x69DB8 0x210 */
/* RODATA 0xB24D8 */
typedef struct {
    short a, b;
} Obj;

extern signed char D_580B48;
extern signed char D_580B4C[];
extern unsigned short D_580B54[], D_580B5C[];
extern const Obj D_B2230[];
extern int D_58FD54;
extern void pmg_push_state(void), pmg_pop_state(void), mtx_push(void), mtx_pop(void), mtx_identity(void), F_67834(void);
extern void F_679DC(float, float, float);
extern void F_679C0(float);
extern void F_67A08(float, float);
extern void F_678AC(int);
extern void mtx_translate(float, float, float);
extern void mtx_turn_x(int), mtx_turn_y(int), pmg_draw_model(int);
extern void F_3C164(short, short, short, short);
extern void F_3BA30(int, int, int, int);

void F_69DB8(void)
{
    char buf[0x100];
    unsigned char i;
    unsigned char hi, lo;

    pmg_push_state();
    F_679DC(0, 0, -1.0f);
    F_679C0(1.0f);
    F_67A08(0, 1.0f);
    F_678AC(3);
    F_67834();
    mtx_push();
    for (i = 0; i <= D_580B48; i++) {
        mtx_identity();
        switch (i) {
        case 0:
            mtx_translate(-1.5f, 1.0f, 0);
            break;
        case 1:
            mtx_translate(-0.5f, 1.0f, 0);
            break;
        case 2:
            mtx_translate(0.5f, 1.0f, 0);
            break;
        case 3:
            mtx_translate(1.5f, 1.0f, 0);
            break;
        }
        mtx_turn_x(D_580B54[i]);
        mtx_turn_y(D_580B5C[i] - 0x8000);
        pmg_draw_model(D_B2230[D_580B4C[i]].a);
    }
    mtx_pop();
    pmg_pop_state();
    hi = (D_58FD54 - 0x80) / 64;
    lo = (D_58FD54 - 0x80) % 64;
    F_3C164(hi, 0x30, 0x2C, 0);
    F_3BA30(0x44, 0x36, 0x2C, 0);
    F_3C164(lo, 0x37, 0x2C, 0);
}
