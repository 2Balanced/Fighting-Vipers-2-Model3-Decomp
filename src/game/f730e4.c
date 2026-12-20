/* FUNC 0x730E4 0x24C */
/* RODATA 0xB4278 */
#include "camera.h"
#include "player.h"
#include "scene.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char D_580DFC, D_580DCC, D_580E08, D_58FD9F;
extern int D_580DEC, D_580E10, D_580E0C, D_580DE4, D_580E18;
extern short D_580DD2, D_580DB4;
extern int D_581A08, D_580DB0, D_58FD54;
extern float D_580E04, D_5813FC;
extern Scene D_293754[];
extern Scene *D_580DF0;
extern Player *D_580DF8, *D_580DE8;
extern Camera *D_7515C;
extern int *D_75130;
extern void player_place(signed char type, float x, float y, float z, short f_c);
extern void player(void), load_stage_record(void), draw_logo(void), demo_swap_fighters(void);
extern void demo_load_fighter(Scene *, Player *), demo_set_motion(Scene *, Player *),
    demo_start_objects(Scene *), demo_show_frame(Scene *);

/* Film: shows the scene, or goes on to the next one; wound back, to the one before. */
void demo_play(void)
{
    Scene *s, *q;

    s = D_580DF0 = &D_293754[D_580DFC];
    D_580DB4 = s->frames;
    if (D_580DD2 < D_580DB4 && D_580DD2 > 0) {
        demo_show_frame(s);
        return;
    }
    g->flag = 0;
    g2->flag = 0;
    if (D_580DD2 > 0) {
        D_580DD2 = 1;
        q = s + 1;
        D_580DFC++;
    } else if (D_580DFC > 1) {
        q = s - 1;
        D_580DFC--;
        D_580DD2 = q->frames;
    } else {
        q = D_293754;
        D_580DFC = 0;
        D_580DD2 = q->frames;
    }
    if (q->end == -1) {
        D_580E08 = 3;
        D_58FD54 = 0xCC;
        draw_logo();
        return;
    }
    if (q->fighter != 0xF) {
        if (s->fighter != q->fighter) {
            demo_swap_fighters();
            D_580E04 = q->height;
            player_place(D_580DF8->no, 0, D_580E04, 0, 0);
            demo_load_fighter(q, D_580DE8);
            cur = D_580DF8;
            player();
            if (q->fighter == 0xB) {
                D_580DF8->in_film = 1;
                *D_75130 |= 2;
            }
        }
        demo_set_motion(q, D_580DF8);
    }
    D_580DCC = 0;
    D_580DEC = 0;
    D_580E10 = 0;
    D_580E0C = 0;
    D_580DE4 = 0;
    D_580E18 = 0;
    D_7515C->track_frame = 0;
    D_580DB0 = q->nSlides;
    D_581A08 = (int)q->track;
    D_58FD9F = q->stage;
    load_stage_record();
    D_5813FC = q->ground;
    demo_start_objects(q);
    demo_show_frame(q);
}
