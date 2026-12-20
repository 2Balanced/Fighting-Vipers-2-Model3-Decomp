/* FUNC 0x3FE98 0x29C */
/* RODATA 0xA14F8 */
#include "book.h"
#include "moves.h"
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

extern Chara *D_7F9CC[];
extern PartModel D_7FC7C[], D_7FB64[];
extern float D_5813E8;
extern char *D_580D10;
extern int D_580CF8;
extern unsigned char D_580CAB, D_58FDAF;
extern unsigned char D_5818F6[];
extern Settings D_120520;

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

    p = D_7F9CC[g->chara];
    g->chara_data = p;
    g->moves = p->moves;
    g->jump_reach = p->jump_reach;
    g->own_gravity = p->gravity * D_5813E8;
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
    D_580D10 = ((char *)&g->keys_used);
    D_580CF8 = (int)g->keys;
    g->joints = (int)p->joints;
    a = (int)p->joints;
    b = a + 0x7BC;
    skeleton_build(0, 0x40, g->nodes, a);
    skeleton_build(0x21, 2, g->weapon_nodes, b);
    skeleton_set_parents(g->nodes, 0);
    skeleton_set_parents(g->weapon_nodes, 0);
    if (D_580CAB == 0)
        player_make_stances();
    D_58FDAF = 0xA;
    player_set_armor_values();
    player_set_models(p);
    g->chest_model = p->chest_model;
    g->in_film = 0;
    d = g->worn;
    s = p->parts;
    if (g->chara == 0xA && (D_120520.bike_logo == 0 || D_120520.country != 0))
        s = D_7FC7C;
    else if (g->chara == 2 && D_5818F6[g->no] != 0)
        s = D_7FB64;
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
    if (D_580CAB == 0) {
        g->flag |= 0x400;
        set_motion(g->moves->stand);
    }
}
