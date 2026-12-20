/* FUNC 0x5F004 0x33C */
/* RODATA 0xB1634 */
#include "camera.h"
#include "pad.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");

extern Player *D_7511C, *D_75120;
extern Entry *D_75108, *D_7510C;
extern Camera *D_7515C;
extern Chara *D_7F9CC[];
extern const float D_B1610[2];
extern Pad D_3179CC[];
extern unsigned char D_58FD9F, D_5818F6[], D_279668[], D_279670[], D_580E08, D_2748BC[], D_2748B8[], D_58FDAA, D_58145F, D_279691, D_279692;
extern int D_279694[], D_2750B8;
extern float D_279680[];
extern unsigned short D_26FD68[];

extern void pmg_set_defaults(void), pads_set_repeat(int, int), load_stage_record(void),
    clear_layers_0_2(void), foe_info_reset(void), draw_select_back(void), entry_split_costumes(void),
    player_reset_armor(void);
extern signed char fighter_at_cursor(signed char);
extern void player_load_textures(unsigned char);
extern void draw_tiles();

/* Sets up the screen on which the fighter is chosen. */
void entry_init(void)
{
    Player *tbl[2];
    Player *p;
    Camera *c;
    Entry *o;

    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    pmg_set_defaults();
    pads_set_repeat(0x14, 0xA);
    D_58FD9F = 0x1A;
    load_stage_record();
    clear_layers_0_2();
    foe_info_reset();
    draw_select_back();
    if (D_3179CC[0].held & 0x200)
        D_5818F6[0] = 1;
    if (D_3179CC[1].held & 0x200)
        D_5818F6[1] = 1;
    if (D_3179CC[0].held & 0x100)
        D_5818F6[0] = 0;
    if (D_3179CC[1].held & 0x100)
        D_5818F6[1] = 0;
    c = D_7515C;
    c->pos.x = 0;
    c->pos.y = 0.6f;
    c->pos.z = 3.1f;
    c->xang = 0;
    c->yang = 0;
    c->zang = 0;
    c->view_ang = 0x2000;
    c->cam_mode = 0;
    o = cur;
    D_279694[0] = 0;
    D_279694[1] = 0;
    if (D_279668[0] == D_279668[1])
        entry_split_costumes();
    if (D_580E08 != 0) {
        D_2748BC[0] = D_2748BC[1] = 0xFF;
        D_2748B8[0] = D_2748B8[1] = 0xFF;
        D_580E08 = 0;
    }
    if (D_2750B8 != 0) {
        D_2748BC[0] = D_2748BC[1] = 0xFF;
        D_2748B8[0] = D_2748B8[1] = 0xFF;
    }
    if ((D_58FDAA & 1) || (D_75108->flag & 2)) {
        g = D_7511C;
        p = g;
        p->chara = fighter_at_cursor(D_279668[0]);
        p->color = D_279670[0];
        p->ypos_adjust = D_7F9CC[p->chara]->ypos_adjust;
        player_reset_armor();
        player_load_textures(0);
        D_279680[0] = D_B1610[0];
    }
    if ((D_58FDAA & 2) || (D_7510C->flag & 2)) {
        g = D_75120;
        p = g;
        p->chara = fighter_at_cursor(D_279668[1]);
        p->color = D_279670[1];
        p->ypos_adjust = D_7F9CC[p->chara]->ypos_adjust;
        player_reset_armor();
        player_load_textures(1);
        D_279680[1] = D_B1610[1];
    }
    g = tbl[o->no];
    o->flag &= ~0x20;
    if (D_58145F != 0)
        draw_tiles(D_26FD68, 0x26, 0x15, 8, 0);
    D_279691 = 0;
    D_279692 = 0;
}
