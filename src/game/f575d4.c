/* FUNC 0x575D4 0x620 */
#include "cloth.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");

extern RamObject D_471C48[2][16];
extern float D_431C48[2][4][0x2000];
extern char D_2766D0[], D_276720[], D_276738[], D_276750[], D_276954[], D_27696C[], D_2768CC[], D_2767F4[], D_276844[], D_2769BC[], D_276A60[], D_276AE8[];
extern unsigned char D_120557;
extern int D_581438;
extern float *ramobj_load();
extern void cloth_clear(Player *, RamObject *, void *);
extern void mtx_push(void), mtx_identity(void), mtx_pop(void);
extern void mtx_store(float *);

/* Sets up the cloth of a fighter, for those who wear some. */
void player_load_cloth(Player *p)
{
    signed char no;
    int i, j;
    float *s, *d, *b;
    float (*m)[12];

    cur->flag |= 0x80000000;
    no = p->no;
    switch (p->chara) {
    case 1:
        ramobj_load(&D_471C48[no][0], 0x4FB, D_431C48[no][0]);
        cloth_clear(p, &D_471C48[no][0], D_2766D0);
        ramobj_load(&D_471C48[no][1], 0x14B1, D_431C48[no][2]);
        D_471C48[no][1].points = D_471C48[no][0].points;
        break;
    case 2:
        ramobj_load(&D_471C48[no][0], 0x502, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x503, D_431C48[no][1]);
        ramobj_load(&D_471C48[no][2], 0x504, D_431C48[no][2]);
        cloth_clear(p, &D_471C48[no][0], D_276720);
        cloth_clear(p, &D_471C48[no][1], D_276738);
        cloth_clear(p, &D_471C48[no][2], D_276750);
        break;
    case 11:
        b = ramobj_load(&D_471C48[no][0], 0x50D, D_431C48[no][0]);
        b = ramobj_load(&D_471C48[no][1], 0x510, b);
        b = ramobj_load(&D_471C48[no][2], 0x511, b);
        b = ramobj_load(&D_471C48[no][3], 0x506, b);
        b = ramobj_load(&D_471C48[no][4], 0x50A, b);
        b = ramobj_load(&D_471C48[no][5], 0x509, b);
        b = ramobj_load(&D_471C48[no][6], 0x508, b);
        b = ramobj_load(&D_471C48[no][7], 0x50B, b);
        ramobj_load(&D_471C48[no][8], 0x507, b);
        cloth_clear(p, &D_471C48[no][0], D_2768CC);
        cloth_clear(p, &D_471C48[no][1], D_276954);
        cloth_clear(p, &D_471C48[no][2], D_27696C);
        j = D_120557 == 0 ? 0x2D : 0x1B;
        for (i = 3; i < 9; i++) {
            D_471C48[no][i].kind = 3;
            D_471C48[no][i].tex_size = j;
            D_471C48[no][i].tex_x = 0;
            D_471C48[no][i].tex_y = 0;
        }
        break;
    case 3:
        ramobj_load(&D_471C48[no][0], 0x56C, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x5AC, D_431C48[no][2]);
        cloth_clear(p, &D_471C48[no][0], D_2767F4);
        cloth_clear(p, &D_471C48[no][1], D_276844);
        break;
    case 0:
        ramobj_load(&D_471C48[no][0], 0x512, D_431C48[no][0]);
        cloth_clear(p, &D_471C48[no][0], D_2769BC);
        break;
    case 6:
        if ((p->armor_flag & 8) && D_581438 > 0x1D) {
            for (i = 0; i < 3; i++)
                D_471C48[no][i].size = 0;
        } else {
        ramobj_load(&D_471C48[no][0], 0x525, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x14AD, D_431C48[no][2]);
        cloth_clear(p, &D_471C48[no][0], D_276A60);
        cloth_clear(p, &D_471C48[no][1], D_276AE8);
        }
        break;
    case 4:
        b = ramobj_load(&D_471C48[no][0], 0x4F8, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x43A, b);
        for (i = 0; i < 2; i++) {
            s = D_471C48[no][i].source;
            d = D_471C48[no][i].points;
            D_471C48[no][i].kind = 2;
            for (j = 0; j < D_471C48[no][i].count * 3; j++)
                *d++ = *s++;
        }
        break;
    }
    m = p->mtx[0];
    mtx_push();
    mtx_identity();
    for (i = 0; i < 24; i++)
        mtx_store(m[i]);
    mtx_pop();
}
