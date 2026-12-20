/* FUNC 0x72E8C 0x238 */
/* RODATA 0xB4274 */
#include "camera.h"
#include "pad.h"
#include "player.h"
#include "scene.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char D_580DFC, D_580DDA, D_580E08, D_58FD9F, D_292916;
extern int D_580DEC, D_580E10, D_580E0C, D_580DE4, D_580E18, D_580DC4;
extern short D_580DD2;
extern int D_274654, D_5813F0, D_5814B4, D_581A08, D_580DB0, D_274640, D_274634;
extern float D_580E04, D_5813FC;
extern Scene D_293754;
extern Player *D_7511C, *D_75120, *D_580DF8, *D_580DE8;
extern Camera *D_7515C;
extern Pad D_3179CC[2];
extern char D_3111CC[];
extern volatile int D_F110003C;
extern char D_F1000000[];
extern void player_place(signed char type, float x, float y, float z, short f_c);
extern void player(void), load_stage_record(void), clear_text_layer(void), load_demo_tiles(void);
extern void demo_load_fighter(Scene *, Player *), demo_set_motion(Scene *, Player *),
    demo_start_objects(Scene *);
extern void fill_word_block(void *, int, int);

/* Film: the first scene. */
void demo_start(void)
{
    Scene *s = &D_293754;
    int n = 0;

    D_580DFC = 0;
    D_580DEC = n;
    D_580E10 = n;
    D_580E0C = n;
    D_580DE4 = n;
    D_580E18 = n;
    D_580DC4 = n;
    D_580DDA = 0;
    D_580DD2 = 1;
    D_580E08 = 2;
    D_274654 = 0x300;
    D_5813F0 |= 0x20;
    D_5814B4 = 1;
    D_580DF8 = D_7511C;
    D_580DE8 = D_75120;
    g = D_580DF8;
    g->flag = 0;
    g2 = D_580DE8;
    g2->flag = 0;
    D_7515C->track_frame = 0;
    D_7515C->cam_mode = 0x1C;
    D_581A08 = (int)s->track;
    D_580E04 = s->height;
    D_580DB0 = s->nSlides;
    player_place(D_580DF8->no, 0, s->height, 0, 0);
    cur = D_580DF8;
    player();
    D_58FD9F = s->stage;
    load_stage_record();
    D_5813FC = s->ground;
    demo_load_fighter(s, D_580DE8);
    demo_set_motion(s, D_580DF8);
    demo_start_objects(s);
    if (D_3179CC[0].held == 0x20 && D_3179CC[1].held == 0x20)
        D_292916 = 1;
    else
        D_292916 = 0;
    clear_text_layer();
    load_demo_tiles();
    fill_word_block(D_3111CC, 0x800, 0);
    fill_word_block(D_F1000000, 0x10, 0xF0F0F0F);
    D_F110003C = 0;
    D_274640 = 1;
    D_274634 = 1;
}
