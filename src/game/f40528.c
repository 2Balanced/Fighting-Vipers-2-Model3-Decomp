/* FUNC 0x40528 0x154 */
#include "player.h"

register Player *g asm("r14");

/* Keeps the values of this frame of one fighter for the next one. */
void player_save_last_frame(void)
{
    g->old_flag = g->flag;
    g->older_mot_kind = g->last_mot_kind;
    g->older_mot_kind2 = g->old_mot_kind2;
    g->old_mot_kind2 = g->mot_kind2;
    g->old_down_counter = g->down_counter;
    g->old_mot_num = g->mot_num;
    g->old_mot_coma = g->mot_coma;
    g->old_mot_comaf = g->mot_comaf;
    g->old_spd.x = g->spd.x;
    g->old_spd.y = g->spd.y;
    g->old_spd.z = g->spd.z;
    g->old_pos.x = g->pos.x;
    g->old_pos.y = g->pos.y;
    g->old_pos.z = g->pos.z;
    g->old_gpos.x = g->gpos.x;
    g->old_gpos.y = g->gpos.y;
    g->old_gpos.z = g->gpos.z;
    g->old_origin.x = g->mot_origin.x;
    g->old_origin.y = g->mot_origin.y;
    g->old_origin.z = g->mot_origin.z;
    g->last_mot_kind = g->mot_kind;
    g->last_mot_kind2 = g->mot_kind2;
    g->last_motd_kind = g->motd_kind;
    g->last_flag = g->flag;
    g->last_en_flag = g->en_flag;
    g->last_attk_guard = g->attk_guard;
    g->last_mot_coma = g->mot_coma;
    g->last_mot_comaf = g->mot_comaf;
    g->last_motd_main = g->motd_main;
    g->last_attack_no = g->attack_no;
    g->last_yang = g->yang;
    g->last_gyang = g->gyang;
    g->last_act_yang = g->act_yang;
    g->last_action.w = g->action.w;
    g->last_strength = g->strength;
    g->old_buttons = g->buttons;
}
