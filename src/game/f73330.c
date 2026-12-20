/* FUNC 0x73330 0x2E4 */
/* RODATA 0xB4280 */
#include "cloth.h"
#include "player.h"
#include "scene.h"
#include "task.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern short D_580DD2;
extern Player *D_580DF8, *D_580DE8;
extern unsigned char D_580DCC, D_292914, D_580F00, D_58FD9F;
extern int D_580DEC, D_580DB0, D_580E10, D_580E0C, D_580DC0, D_580DC4, D_580E1C;
extern int D_580DE4, D_580E18, D_580EA0;
extern Wind *D_75130;
extern Task *D_75140, *D_75144;
extern void player_run_motion(void), player_make_pose(void), clear_text_layer(void), load_stage_record(void);
extern void draw_ending_text(unsigned char, short, short);
extern void demo_move_text(int);

/* Film: one frame of a scene with its text. */
void demo_show_frame(Scene *s)
{
    unsigned short *t = s->cuts;
    int hit;
    Slide *r;

    g = cur = D_580DF8;
    g2 = D_580DE8;
    g->mot_comaf = g->mot_coma = D_580DD2;
    player_run_motion();
    player_make_pose();
    hit = 0;
    if (D_580DD2 >= t[D_580DCC]) {
        D_580DCC++;
        hit = 1;
    }
    r = &s->slides[D_580DEC];
    if (D_292914 == 0)
        clear_text_layer();
    if (D_580DB0 != 0) {
        if (D_580E10 == r->at) {
            D_580E0C = 0xF;
            D_580DC0 = r->x;
            D_580E1C = r->y;
            D_580DE4 = r->frames;
            D_580E18 = r->text;
            D_580DC4 = r->step;
            D_580DEC++;
        }
        if (D_580DE4 > 0) {
            D_580DE4--;
            draw_ending_text(D_580E18, D_580DC0, D_580E1C);
        }
        if (D_580E0C > 0) {
            D_580E0C--;
            demo_move_text(D_580DC4);
        }
    }
    D_580E10++;
    if (D_580DD2 == 1 || hit) {
        D_75130->flag |= 0xC;
        D_75140->flag |= 4;
        D_75144->flag |= 4;
        if (s->fighter == 6 && D_580DCC == 2) {
            D_58FD9F = 0x16;
            load_stage_record();
        }
    }
    if (D_580F00 & 0x80) {
        if (D_580EA0 & 1)
            D_580DD2 += 4;
        else if (D_580EA0 & 2)
            D_580DD2 -= 4;
        else
            D_580DD2++;
        if (D_580DD2 < 0)
            D_580DD2 = 0;
    } else
        D_580DD2++;
}
