/* FUNC 0x5F004 0x33C */
/* RODATA 0xB1634 */
#include "camera.h"
#include "pad.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");

extern Player *player0_ptr, *player1_ptr;
extern Entry *entry1_ptr, *entry2_ptr;
extern Camera *camera_ptr;
extern Chara *chara_records[];
extern const float select_start_x[2];
extern Pad player_pads[];
extern unsigned char stage_no, raxel_guitar_2[], entry_cursors[], entry_costumes[], demo_state,
    loaded_colors[], loaded_charas[],
    entry_players, survival_mode, kuhn_shown, delsol_shown;
extern int entry_still_times[], tex_send_flag;
extern float entry_start_x[];
extern unsigned short tiles_survival_mode[];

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

    tbl[0] = player0_ptr;
    tbl[1] = player1_ptr;
    pmg_set_defaults();
    pads_set_repeat(0x14, 0xA);
    stage_no = 0x1A;
    load_stage_record();
    clear_layers_0_2();
    foe_info_reset();
    draw_select_back();
    if (player_pads[0].held & 0x200)
        raxel_guitar_2[0] = 1;
    if (player_pads[1].held & 0x200)
        raxel_guitar_2[1] = 1;
    if (player_pads[0].held & 0x100)
        raxel_guitar_2[0] = 0;
    if (player_pads[1].held & 0x100)
        raxel_guitar_2[1] = 0;
    c = camera_ptr;
    c->pos.x = 0;
    c->pos.y = 0.6f;
    c->pos.z = 3.1f;
    c->xang = 0;
    c->yang = 0;
    c->zang = 0;
    c->view_ang = 0x2000;
    c->cam_mode = 0;
    o = cur;
    entry_still_times[0] = 0;
    entry_still_times[1] = 0;
    if (entry_cursors[0] == entry_cursors[1])
        entry_split_costumes();
    if (demo_state != 0) {
        loaded_colors[0] = loaded_colors[1] = 0xFF;
        loaded_charas[0] = loaded_charas[1] = 0xFF;
        demo_state = 0;
    }
    if (tex_send_flag != 0) {
        loaded_colors[0] = loaded_colors[1] = 0xFF;
        loaded_charas[0] = loaded_charas[1] = 0xFF;
    }
    if ((entry_players & 1) || (entry1_ptr->flag & 2)) {
        g = player0_ptr;
        p = g;
        p->chara = fighter_at_cursor(entry_cursors[0]);
        p->color = entry_costumes[0];
        p->ypos_adjust = chara_records[p->chara]->ypos_adjust;
        player_reset_armor();
        player_load_textures(0);
        entry_start_x[0] = select_start_x[0];
    }
    if ((entry_players & 2) || (entry2_ptr->flag & 2)) {
        g = player1_ptr;
        p = g;
        p->chara = fighter_at_cursor(entry_cursors[1]);
        p->color = entry_costumes[1];
        p->ypos_adjust = chara_records[p->chara]->ypos_adjust;
        player_reset_armor();
        player_load_textures(1);
        entry_start_x[1] = select_start_x[1];
    }
    g = tbl[o->no];
    o->flag &= ~0x20;
    if (survival_mode != 0)
        draw_tiles(tiles_survival_mode, 0x26, 0x15, 8, 0);
    kuhn_shown = 0;
    delsol_shown = 0;
}
