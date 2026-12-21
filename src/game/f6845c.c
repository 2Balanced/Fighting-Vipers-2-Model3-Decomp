/* FUNC 0x6845C 0x30C */
/* RODATA 0xB21B8 */
#include "player.h"

typedef struct {
    int model, shadow, flag;            /* 0x0 */
    float height, radius, weight;       /* 0xC */
    unsigned short xang, yang, zang;    /* 0x18 */
    unsigned short rest_xang, rest_yang, rest_zang; /* 0x1E */
} PieceStart;

register Player *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern const unsigned short armor_piece_turns[];
extern PieceStart **armor_starts[];
extern void armor_piece_start(ArmorPiece *);
extern void armor_load_mirror_piece(void);

/* The pieces of a half that has just come off start to fly. */
void armor_throw_pieces(void)
{
    ArmorPiece *p = g->pieces;
    PieceStart **tab = armor_starts[g->chara];
    signed char n;
    float x, y, z;
    int zero;

    if (g->armor_flag & 0x10) {
        n = g->armor_flag & 0x20 ? 0x18 : 0xE;
    } else if (g->armor_flag & 0x20) {
        n = 0xA;
        tab += 14;
        p += 10;
    } else
        return;
    x = g->gpos.x;
    y = g->gpos.y;
    z = g->gpos.z;
    g->burst_frame = 0;
    g->burst = 1;
    g->armor_flag &= ~0x30;
    g->burst_pos.x = x;
    g->burst_pos.y = y;
    g->burst_pos.z = z;
    g->f19D8 = 0;
    g->piece_no = (int)(x + y - z * 23671.0f) & 0x1F;
    while ((unsigned int)n-- > 0) {
        PieceStart *s = *tab;

        if (s != 0) {
            p->pos.x = x;
            p->pos.y = y;
            p->pos.z = z;
            p->flag = s->flag | 1;
            p->height = s->height;
            p->model = s->model;
            p->shadow = s->shadow;
            p->bounces = 0;
            p->turn = armor_piece_turns[n & 0xF];
            p->radius = s->radius;
            p->weight = s->weight;
            p->xang = s->xang;
            p->yang = s->yang;
            p->zang = s->zang;
            p->rest_xang = s->rest_xang;
            p->rest_yang = s->rest_yang;
            p->rest_zang = s->rest_zang;
            armor_piece_start(p);
        } else {
            zero = 0;
            p->pos.x = p->pos.y = p->pos.z = zero;
            p->spd.x = p->spd.y = p->spd.z = zero;
            p->xang = p->yang = p->zang = zero;
            p->flag = p->height = p->model = zero;
            p->bounces = p->turn = p->radius = zero;
            p->rest_xang = p->rest_yang = p->rest_zang = zero;
            p->weight = p->shadow = zero;
        }
        p++;
        tab++;
    }
    if (g->chara == 4)
        armor_load_mirror_piece();
}
