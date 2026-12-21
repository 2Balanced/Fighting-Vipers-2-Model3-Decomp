/* FUNC 0x67DDC 0x5D4 */
/* RODATA 0xB2190 */
#include "player.h"

register Player *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern int game_timer;
extern const signed char attk_point_armor[][2];

void player_lose_all_armor(Player *p);

/* A move that throws off one's own armour. */
void player_shed_armor(void)
{
    if (g->mot_kind2 & 0x2000000) {
        g->piece_angle = 0x6000;
        g->piece_speed = 0.1f;
        player_lose_all_armor(g);
    }
}

/* All armour comes off. */
void player_lose_all_armor(Player *p)
{
    int f = p->armor_flag;
    float x;

    if (p->flag & 2)
        return;
    x = p->weight_h;
    p->weight_all = x;
    if (!(f & 4)) {
        p->weight_all = x - p->weight_u;
        f |= 0x14;
    }
    if (!(f & 8)) {
        p->weight_all = p->weight_all - p->weight_d;
        f |= 0x28;
    }
    p->armor_flag = f;
    p->flag |= 0x802;
    p->damage_u = p->limit_u;
    p->damage_d = p->limit_d;
}

/* Notes which half of the opponent's armour is damaged beyond its strength. */
void armor_note_loose(void)
{
    int f = g2->armor_flag;

    if (!(f & 5) && g2->damage_u > g2->limit_u)
        f |= 1;
    if (!(f & 0xA) && g2->damage_d > g2->limit_d)
        f |= 2;
    g2->armor_flag = f;
}

/* A blow of a move marked for it (mot_kind2: replay) takes off the half it strikes, if that is
   loose already. One that wins the match by such a move or a super K.O. takes off everything. */
void armor_break_loose(void)
{
    signed char k;
    int a, f;

    if (g->atk_res & 1)
        return;
    if ((g->match_won & 1) && (g->finish_kind & 0x20000008)) {
        player_lose_all_armor(g2);
        return;
    }
    k = attk_point_armor[g->attk_point][0];
    a = g2->mot_kind;
    if (!(g->mot_kind2 & 0x20000000))
        return;
    if (g2->old_flag & 0x4000000)
        return;
    if (a & 0x40000) {
        if (a & 0x10000000) {
            if (k != 0)
                return;
        } else if (k == 0)
            return;
    }
    if (g2->chara == 12 || g2->chara == 13)
        k = 2;
    f = g2->armor_flag;
    switch (k) {
    case 0:
        if (f & 4)
            return;
        if (!(f & 1))
            return;
        g2->weight_all -= g2->weight_u;
        f |= 0x14;
        break;
    case 1:
        if (f & 8)
            return;
        if (!(f & 2))
            return;
        g2->weight_all -= g2->weight_d;
        f |= 0x28;
        break;
    case 2:
        if (f & 4)
            return;
        if (!(f & 1))
            return;
        g2->weight_all -= g2->weight_u;
        g2->weight_all -= g2->weight_d;
        f |= 0x3C;
        break;
    }
    if (f & 4) {
        if (f & 8) {
            g2->flag |= 2;
            g2->flag |= 0x800;
        }
    }
    g2->armor_flag = f;
}

/* What a blow does to the opponent's armour. */
void armor_take_damage(void)
{
    unsigned char n;
    signed char k;
    int f;

    if (game_timer <= 0)
        return;
    if (g2->flag & 2)
        return;
    if (!(g->atk_res & 3))
        return;
    if (!(g2->flag & 0x4000000)) {
        if (g2->yara_mask == 0)
            return;
        n = g->motd_damage;
        k = attk_point_armor[g->attk_point][1];
        f = g2->armor_flag;
        if (g2->mot_kind & 0x40000)
            n += n >> 1;
        if (k == 2)
            n -= n >> 2;
        if (g2->chara == 12 || g2->chara == 13) {
            if (!(f & 5)) {
                g2->damage_u += n;
                g2->damage_d += n;
            }
        } else {
            if (k != 0) {
                if (!(f & 0xA))
                    g2->damage_d += n;
                if (k == 2 && !(f & 5))
                    g2->damage_u += n;
            } else if (!(f & 5))
                g2->damage_u += n;
        }
    }
    armor_break_loose();
    armor_note_loose();
}

/* Half as much damage again where the armour is gone. Nothing calls it. */
signed char armor_raise_damage(signed char a)
{
    unsigned char k = attk_point_armor[g->attk_point][1];

    switch (k) {
    case 0:
        if (g2->armor_flag & 4)
            a += a >> 1;
        break;
    case 1:
        if (g2->armor_flag & 8)
            a += a >> 1;
        break;
    case 2:
        if ((g2->armor_flag & 0xC) == 0xC)
            a += a >> 1;
        break;
    }
    return a;
}

/* Clears n pieces of the armour. */
void armor_clear_pieces(signed char n, ArmorPiece *p, int *src)
{
    int zero = 0;

    while ((unsigned int)n-- > 0) {
        p->pos.x = p->pos.y = p->pos.z = zero;
        p->spd.x = p->spd.y = p->spd.z = zero;
        p->xang = p->yang = p->zang = zero;
        p->flag = p->height = p->model = zero;
        p->bounces = p->turn = p->radius = zero;
        p->rest_xang = p->rest_yang = p->rest_zang = zero;
        p->weight = p->shadow = zero;
        if (*src != 0)
            p->flag = 0x10;
        p++;
        src++;
    }
}
