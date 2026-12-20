/* FUNC 0x46164 0x360 */
/* RODATA 0xA1688 */
/* DATA 0x2748E0 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

float D_2748E0 = 0.65;
float D_2748E4 = 0.5;
float D_2748E8 = 0.4;
float D_2748EC = 0.3;
float D_2748F0 = 0.5;
float D_2748F4 = 0.6;
float D_2748F8 = 0.7;
float D_2748FC = 0.75;
float D_274900 = 0;
float D_274904 = 1.8;
float D_274908 = 0.5;
float D_27490C = 0.3;
float D_274910 = 0.7;
float D_274914 = 0.6;
float D_274918 = 0.3;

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
        v = D_2748E0;
    } else if (n > 10) {
        v = D_2748E4;
    } else if (n > 5) {
        v = D_2748E8;
    } else {
        v = D_2748EC;
    }
    q = v;
    p = q;
    if ((any & 0x8200) == 0x8200) {
        if (any & 0x880000) {
            if ((a & 0x200) && (b & 0x8000)) {
                p = D_27490C;
                q = zero;
            } else {
                q = D_27490C;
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
            p *= D_274908;
        } else {
            p = zero;
            q *= D_274908;
        }
    } else if (any & 0x8000) {
        if (both & 0x8000) {
            p = q;
        } else if (a & 0x8000) {
            p = q * D_274900;
            q = q * D_274904;
        } else {
            q *= D_274900;
            p *= D_274904;
        }
    } else if (any & 0x800000) {
        if (g->en_dist < D_274914 && !((a ^ b) & 0x8080000)) {
            cur->nosink++;
            q = D_274910;
            p = q;
        } else if (both & 0x800000) {
            q *= D_2748F8;
            p *= D_2748F8;
        } else if (a & 0x800000) {
            p *= D_2748F0;
            q *= D_2748F4;
        } else {
            q *= D_2748F0;
            p *= D_2748F4;
        }
    }
    if (g->en_dist < D_274918 && !(any & 0x8080000)) {
        d = D_274918 * 0.5;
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
