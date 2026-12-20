/* FUNC 0x66F04 0xA4 */
typedef struct {
    char pad[0xE2];
    unsigned char bE2;
} Obj;

extern int D_581950;
extern int D_581738;
extern unsigned char D_2797A8;
extern Obj *D_7515C;
extern void pmg_push_state(void);
extern void pmg_draw_model(int);
extern void pmg_pop_state(void);

void F_66F04(void)
{
    int flags = D_581950;

    pmg_push_state();
    if (D_7515C->bE2 != 3) {
        if ((D_2797A8 | (D_581738 & 0x40000000)) != 0 && !(flags & 1))
            pmg_draw_model(0x6a5);
        if (!(flags & 4))
            pmg_draw_model(0x6a2);
        if (!(flags & 8))
            pmg_draw_model(0x6a0);
        if (!(flags & 0x10))
            pmg_draw_model(0x69f);
    }
    pmg_pop_state();
}
