/* FUNC 0x43684 0xB4 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
extern unsigned char attk_unit_mirrored[];

/* Command 4: an attack. */
AttackCmd *move_attack(AttackCmd *p)
{
    g->attk_unit = p->unit;
    g->attk_point = p->point;
    g->base_damage = p->damage;
    g->motd_damage = p->damage;
    g->stun = p->how;
    g->attk_angle = -p->angle;
    g->attk_bits = p->mask;
    g->hit_sounds = p->sound;
    g->strength = p->strength;
    g->stun_guarded = p->guarded;
    g->stun_hit = p->hit;
    g->stun_counter = p->counter;
    g->attacks++;
    if (g->flag & 0x2000000) {
        if (g->weapon_flag & 0x20) {
            if ((unsigned int)(g->attk_unit - 0x2b) > 1)
                g->attk_unit = attk_unit_mirrored[g->attk_unit];
        } else {
            g->attk_unit = attk_unit_mirrored[g->attk_unit];
        }
    }
    return p + 1;
}
