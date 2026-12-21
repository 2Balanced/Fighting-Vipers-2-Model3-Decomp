/* FUNC 0x66F04 0xA4 */
#include "camera.h"

extern int knocked_pieces;
extern int arena_view_bits;
extern unsigned char all_walls_shown;
extern Camera *camera_ptr;
extern void pmg_push_state(void);
extern void pmg_draw_model(int);
extern void pmg_pop_state(void);

/* The four jets around the ring of the stage AC_CARRIER, until a fighter was thrown into them. */
void ac_carrier_draw_pieces(void)
{
    int flags = knocked_pieces;

    pmg_push_state();
    if (camera_ptr->cam_mode != 3) {
        if ((all_walls_shown | (arena_view_bits & 0x40000000)) != 0 && !(flags & 1))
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
