/* FUNC 0x74248 0x110 */
/* RODATA 0xB428C */
#include "scene.h"

extern unsigned char demo_cut_no;
extern unsigned char board_switches;
extern float demo_light_direct, demo_light_ambient, fighter_light_intensity;
extern short demo_light_xang, demo_light_yang;
extern float demo_adj_amb;
extern short demo_obj_xang, demo_obj_yang;
extern char demo_light_dir[];
extern void mtx_push(void), mtx_identity(void), mtx_pop(void);
extern void mtx_turn_y(short), mtx_turn_x(short);
extern void mtx_vec_to(void *, float, float, float);

/* Film: the light of the scene. */
void demo_set_light(Scene *a)
{
    Light *r = &a->lights[demo_cut_no];

    mtx_push();
    mtx_identity();
    if (!(board_switches & 1)) {
        demo_light_direct = fighter_light_intensity;
        demo_light_ambient = r->ambient;
        mtx_turn_y(demo_light_yang = r->turn_y);
        mtx_turn_x(demo_light_xang = r->turn_x);
    } else {
        demo_light_direct = fighter_light_intensity;
        demo_light_ambient = demo_adj_amb;
        mtx_turn_y(demo_light_yang = demo_obj_yang);
        mtx_turn_x(demo_light_xang = demo_obj_xang);
    }
    mtx_vec_to(demo_light_dir, 0, 0, 1.0f);
    mtx_pop();
}
