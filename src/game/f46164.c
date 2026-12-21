/* FUNC 0x46164 0x360 */
/* RODATA 0xA1688 */
/* DATA 0x2748E0 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

float coli_base_max = 0.65;
float coli_base_l = 0.5;
float coli_base_m = 0.4;
float coli_base_s = 0.3;
float coli_attk_attack = 0.5;
float coli_attk_normal = 0.6;
float coli_attk_both = 0.7;
float coli_air_combo = 0.75;
float coli_down_down = 0;
float coli_down_stand = 1.8;
float coli_ride_on = 0.5;
float coli_ride_on_y = 0.3;
float coli_nosink = 0.7;
float coli_dist = 0.6;
float coli_abs_dist = 0.3;

/* Shares out the push between two bodies that overlap, by what both are doing. */
void coli_share_push(void)
{
    float zero = 0;
    float k, v, p, q, d;
    int a, b, both, any, n;

    k = cur->coli_sink_e;
    if (k == zero)
        return;
    a = g->mot_kind;
    b = g2->mot_kind;
    both = a & b;
    any = a | b;
    if (!((g->mot_kind2 | g2->mot_kind2) & 0x100) && (any & 0x3000)) {
        if ((any & 0x3000) == 0x3000)
            cur->nage_timer = 0xC;
        return;
    }
    n = cur->coli_count_e;
    if (cur->nage_timer > 0) {
        if (any & 0x8000000) {
            cur->nage_timer = 0;
        } else if (!(both & 0x20000)) {
            cur->nage_timer = 0;
        } else {
            cur->nage_timer--;
            v = 0.05f;
        }
    } else if (n > 15) {
        v = coli_base_max;
    } else if (n > 10) {
        v = coli_base_l;
    } else if (n > 5) {
        v = coli_base_m;
    } else {
        v = coli_base_s;
    }
    q = v;
    p = q;
    if ((any & 0x8200) == 0x8200) {
        if (any & 0x880000) {
            if ((a & 0x200) && (b & 0x8000)) {
                p = coli_ride_on_y;
                q = zero;
            } else {
                q = coli_ride_on_y;
                p = zero;
            }
            cur->ref_ratio[0] = zero;
            cur->ref_ratio[1] = zero;
            g->coli_move.x = zero;
            g->coli_move.z = zero;
            g2->coli_move.x = zero;
            g2->coli_move.z = zero;
            g->coli_move.y = p * k;
            g2->coli_move.y = q * k;
            return;
        }
        if ((a & 0x200) && (b & 0x8000)) {
            q = zero;
            p *= coli_ride_on;
        } else {
            p = zero;
            q *= coli_ride_on;
        }
    } else if (any & 0x8000) {
        if (both & 0x8000) {
            p = q;
        } else if (a & 0x8000) {
            p = q * coli_down_down;
            q = q * coli_down_stand;
        } else {
            q *= coli_down_down;
            p *= coli_down_stand;
        }
    } else if (any & 0x800000) {
        if (g->en_dist < coli_dist && !((a ^ b) & 0x8080000)) {
            cur->nosink++;
            q = coli_nosink;
            p = q;
        } else if (both & 0x800000) {
            q *= coli_attk_both;
            p *= coli_attk_both;
        } else if (a & 0x800000) {
            p *= coli_attk_attack;
            q *= coli_attk_normal;
        } else {
            q *= coli_attk_attack;
            p *= coli_attk_normal;
        }
    }
    if (g->en_dist < coli_abs_dist && !(any & 0x8080000)) {
        d = coli_abs_dist * 0.5;
        cur->ref_ratio[0] = 0.9999f;
        cur->ref_ratio[1] = -0.9999f;
        g->coli_move.x = cur->dir_gx * d;
        g->coli_move.z = cur->dir_gz * d;
        g2->coli_move.x = -cur->dir_gx * d;
        g2->coli_move.z = -cur->dir_gz * d;
        return;
    }
    cur->ref_ratio[0] = p;
    cur->ref_ratio[1] = q;
    g->coli_move.x = cur->dir_gx * p * k;
    g->coli_move.z = cur->dir_gz * p * k;
    q = -q;
    g2->coli_move.x = cur->dir_gx * q * k;
    g2->coli_move.z = cur->dir_gz * q * k;
}
