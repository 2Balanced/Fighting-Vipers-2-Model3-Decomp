/* FUNC 0x575D4 0x620 */
#include "cloth.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");

extern RamObject cloth_objects[2][16];
extern float cloth_memory[2][4][0x2000];
extern char bahn_cloth[], raxel_cloth_0[], raxel_cloth_1[], raxel_cloth_2[], emi_cloth_1[], emi_cloth_2[],
    emi_cloth_0[], tokio_cloth_0[], tokio_cloth_1[], grace_cloth[], honey_cloth_0[], honey_cloth_1[];
extern unsigned char country;
extern int win_streak;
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
        ramobj_load(&cloth_objects[no][0], 0x4FB, cloth_memory[no][0]);
        cloth_clear(p, &cloth_objects[no][0], bahn_cloth);
        ramobj_load(&cloth_objects[no][1], 0x14B1, cloth_memory[no][2]);
        cloth_objects[no][1].points = cloth_objects[no][0].points;
        break;
    case 2:
        ramobj_load(&cloth_objects[no][0], 0x502, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x503, cloth_memory[no][1]);
        ramobj_load(&cloth_objects[no][2], 0x504, cloth_memory[no][2]);
        cloth_clear(p, &cloth_objects[no][0], raxel_cloth_0);
        cloth_clear(p, &cloth_objects[no][1], raxel_cloth_1);
        cloth_clear(p, &cloth_objects[no][2], raxel_cloth_2);
        break;
    case 11:
        b = ramobj_load(&cloth_objects[no][0], 0x50D, cloth_memory[no][0]);
        b = ramobj_load(&cloth_objects[no][1], 0x510, b);
        b = ramobj_load(&cloth_objects[no][2], 0x511, b);
        b = ramobj_load(&cloth_objects[no][3], 0x506, b);
        b = ramobj_load(&cloth_objects[no][4], 0x50A, b);
        b = ramobj_load(&cloth_objects[no][5], 0x509, b);
        b = ramobj_load(&cloth_objects[no][6], 0x508, b);
        b = ramobj_load(&cloth_objects[no][7], 0x50B, b);
        ramobj_load(&cloth_objects[no][8], 0x507, b);
        cloth_clear(p, &cloth_objects[no][0], emi_cloth_0);
        cloth_clear(p, &cloth_objects[no][1], emi_cloth_1);
        cloth_clear(p, &cloth_objects[no][2], emi_cloth_2);
        j = country == 0 ? 0x2D : 0x1B;
        for (i = 3; i < 9; i++) {
            cloth_objects[no][i].kind = 3;
            cloth_objects[no][i].tex_size = j;
            cloth_objects[no][i].tex_x = 0;
            cloth_objects[no][i].tex_y = 0;
        }
        break;
    case 3:
        ramobj_load(&cloth_objects[no][0], 0x56C, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x5AC, cloth_memory[no][2]);
        cloth_clear(p, &cloth_objects[no][0], tokio_cloth_0);
        cloth_clear(p, &cloth_objects[no][1], tokio_cloth_1);
        break;
    case 0:
        ramobj_load(&cloth_objects[no][0], 0x512, cloth_memory[no][0]);
        cloth_clear(p, &cloth_objects[no][0], grace_cloth);
        break;
    case 6:
        if ((p->armor_flag & 8) && win_streak > 0x1D) {
            for (i = 0; i < 3; i++)
                cloth_objects[no][i].size = 0;
        } else {
        ramobj_load(&cloth_objects[no][0], 0x525, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x14AD, cloth_memory[no][2]);
        cloth_clear(p, &cloth_objects[no][0], honey_cloth_0);
        cloth_clear(p, &cloth_objects[no][1], honey_cloth_1);
        }
        break;
    case 4:
        b = ramobj_load(&cloth_objects[no][0], 0x4F8, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x43A, b);
        for (i = 0; i < 2; i++) {
            s = cloth_objects[no][i].source;
            d = cloth_objects[no][i].points;
            cloth_objects[no][i].kind = 2;
            for (j = 0; j < cloth_objects[no][i].count * 3; j++)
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
