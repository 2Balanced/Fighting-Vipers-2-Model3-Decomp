/* FUNC 0x3FE98 0x29C */
/* RODATA 0xA14F8 */
#include "book.h"
#include "moves.h"
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

extern Chara *chara_records[];
extern PartModel charlie_no_logo[], raxel_other_guitar[];
extern float stage_gravity;
extern char *key_pool_used;
extern int key_pool;
extern unsigned char load_for_demo, smooth_wait;
extern unsigned char raxel_guitar_2[];
extern Settings bookkeep_assignment;

extern void skeleton_build(int, int, Node *, int);
extern void skeleton_set_parents(Node *, Node *);
extern void player_make_stances(void);
extern void player_set_armor_values(void);
extern void player_set_models(Chara *);
extern void fill_word_block(void *, int, int);
extern void copy_word_block(void *, void *, int);
extern void set_motion(unsigned short);

/* Takes over what the data of the chosen character says: motions, models, joints, weight. */
void player_load_chara(void)
{
    Chara *p;
    PartModel *d, *s;
    int a, b;

    p = chara_records[g->chara];
    g->chara_data = p;
    g->moves = p->moves;
    g->jump_reach = p->jump_reach;
    g->own_gravity = p->gravity * stage_gravity;
    g->recovery_frame = p->recovery_frame;
    g->places = (int)p->places;
    g->ball_count = p->ball_count;
    g->texture_no = ((unsigned char *)&p->textures[g->color])[1];
    g->more_texture_no = ((unsigned char *)&p->more_textures[g->color])[1];
    g->ypos_adjust = p->ypos_adjust;
    g->pos.y += p->ypos_adjust;
    g->ball_mask = -0x10;
    g->throw_dist = 1.4f;
    g->throw_dist_low = 1.5f;
    g->throw_dist_back = 1.3f;
    g->f168 = 1.8f;
    g->b5D52 = 1;
    key_pool_used = ((char *)&g->keys_used);
    key_pool = (int)g->keys;
    g->joints = (int)p->joints;
    a = (int)p->joints;
    b = a + 0x7BC;
    skeleton_build(0, 0x40, g->nodes, a);
    skeleton_build(0x21, 2, g->weapon_nodes, b);
    skeleton_set_parents(g->nodes, 0);
    skeleton_set_parents(g->weapon_nodes, 0);
    if (load_for_demo == 0)
        player_make_stances();
    smooth_wait = 0xA;
    player_set_armor_values();
    player_set_models(p);
    g->chest_model = p->chest_model;
    g->in_film = 0;
    d = g->worn;
    s = p->parts;
    if (g->chara == 0xA && (bookkeep_assignment.bike_logo == 0 || bookkeep_assignment.country != 0))
        s = charlie_no_logo;
    else if (g->chara == 2 && raxel_guitar_2[g->no] != 0)
        s = raxel_other_guitar;
    fill_word_block(d, 0x58, -1);
    if (s != (PartModel *)-1) {
        while (s->worn >= 0) {
            copy_word_block(d, s, 0xB);
            s++;
            d++;
        }
        g->s5FBC = s->b13;
    } else {
        g->s5FBC = 0;
    }
    if (load_for_demo == 0) {
        g->flag |= 0x400;
        set_motion(g->moves->stand);
    }
}
