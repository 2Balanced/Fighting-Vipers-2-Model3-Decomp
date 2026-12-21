/* FUNC 0x57D00 0x35C */
/* DATA 0x276B10 */
#include "cloth.h"
#include "player.h"

extern RamObject cloth_objects[2][16];
extern char D_2766D0[], D_276720[], D_276738[], D_276750[], D_276954[], D_27696C[], D_2768CC[], D_2767F4[], D_276844[], D_2769BC[], D_276A60[], D_276AE8[];
extern void cloth_step(Player *, RamObject *, void *);
extern void player_draw_sanman_cloth(Player *);
extern void ramobj_add();

/* Eight steps of 512. The textures of EMI's four last pieces move through them, each at a speed of its
   own. */
short D_276B10[] = {0, 512, 1024, 1536, 2048, 2560, 3072, 3584, 0, 0};

/* Moves all the cloth of a fighter. */
void player_move_cloth(Player *p)
{
    signed char no = p->no;
    RamObject *c;
    short t;

    switch (p->chara) {
    case 1:
        cloth_step(p, &cloth_objects[no][0], D_2766D0);
        ramobj_add(&cloth_objects[no][1]);
        break;
    case 2:
        cloth_step(p, &cloth_objects[no][0], D_276720);
        cloth_step(p, &cloth_objects[no][1], D_276738);
        cloth_step(p, &cloth_objects[no][2], D_276750);
        break;
    case 11:
        cloth_step(p, &cloth_objects[no][1], D_276954);
        cloth_step(p, &cloth_objects[no][2], D_27696C);
        if (!(p->armor_flag & 4)) {
            cloth_step(p, &cloth_objects[no][0], D_2768CC);
            ramobj_add(&cloth_objects[no][3]);
            ramobj_add(&cloth_objects[no][4]);
            ramobj_add(&cloth_objects[no][5]);
            ramobj_add(&cloth_objects[no][6]);
        }
        if (!(p->armor_flag & 8)) {
            ramobj_add(&cloth_objects[no][7]);
            ramobj_add(&cloth_objects[no][8]);
        }
        c = cloth_objects[no];
        c[3].tex_x += 8;
        c[4].tex_x -= 8;
        t = c[4].tex_time++;
        c[5].tex_x = D_276B10[(t >> 3) & 7];
        c[6].tex_x = D_276B10[(t >> 1) & 7];
        c[7].tex_x = D_276B10[(t >> 2) & 7];
        c[8].tex_x = D_276B10[t & 7];
        break;
    case 3:
        cloth_step(p, &cloth_objects[no][0], D_2767F4);
        cloth_step(p, &cloth_objects[no][1], D_276844);
        break;
    case 0:
        if (p->armor_flag & 4)
            cloth_step(p, &cloth_objects[no][0], D_2769BC);
        break;
    case 6:
        if (cloth_objects[no][0].size != 0) {
            cloth_step(p, &cloth_objects[no][0], D_276A60);
            cloth_step(p, &cloth_objects[no][1], D_276AE8);
        }
        break;
    case 4:
        if (!(p->armor_flag & 4))
            player_draw_sanman_cloth(p);
        break;
    }
}
