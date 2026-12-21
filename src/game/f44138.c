/* FUNC 0x44138 0x13C */
/* DATA 0x2748D0 */
#include "player.h"

extern Chara *chara_records[];
extern unsigned char loaded_charas[], loaded_colors[];
extern int dma_time, tex_exec_count, lzss_max_comp, dma_vwait, dma_miss, lzss_miss;
extern void texture_load(int, int, int, int);
extern void texture_queue_clear();

extern Player *player0_ptr[];
extern Player *player1_ptr[];

/* Where the addresses of the two fighters' records are kept. The last two words aren't used here. */
Player **player_load_objects[] = {player0_ptr, player1_ptr, (Player **)0x3B23D70A, (Player **)0x3D000000};

/* Loads the costume's textures if the fighter or the costume has changed. */
void player_load_textures(unsigned char no)
{
    Player *p = *player_load_objects[no];
    Chara *c;

    if (p->chara != loaded_charas[no] || p->color != loaded_colors[no]) {
        loaded_charas[no] = p->chara;
        loaded_colors[no] = p->color;
        c = chara_records[p->chara];
        texture_load(c->textures[p->color], 0, 0, no);
        if (c->more_textures[p->color] != 0xFF)
            texture_load(c->more_textures[p->color], 0, 0, no + 3);
        else
            texture_queue_clear(no + 3);
        dma_time = 0;
        tex_exec_count = 0;
        lzss_max_comp = 0;
        dma_vwait = 0;
        dma_miss = 0;
        lzss_miss = 0;
    }
}
