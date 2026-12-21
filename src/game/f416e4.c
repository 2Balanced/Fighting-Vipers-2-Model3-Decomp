/* FUNC 0x416E4 0x88 */
/* DATA 0x2747C4 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern void event_end();
extern void event_flip_mirror();
extern void event_lie_down();
extern void event_push();
extern void event_sound();
extern void event_status();
extern void event_no_status();
extern void event_flip_status();
extern void event_hurt();
extern void event_voice();
extern void event_unused_10();
extern void event_next_on_buttons();
extern void event_unused_12();
extern void event_no_status_foe();
extern void event_turning();
extern void event_shake();
extern void event_face();
extern void event_hand();
extern void event_down_time();
extern void event_unused_19();
extern void event_unused_20();
extern void event_turn();
extern void event_unused_22();
extern void event_run_to_foe();
extern void event_stop();
extern void event_status2();
extern void event_no_status2();
extern void event_unused_27();
extern void event_unused_28();
extern void event_unused_29();
extern void event_unused_30();
extern void event_turn_round_body();
extern void event_down_extra();
extern void event_unused_33();
extern void event_unused_34();
extern void event_effect();
extern void event_unused_36();
extern void event_part_effect();
extern void event_unused_38();
extern void event_weapon();
extern void event_wall_hit();
extern void event_wall_jump();
extern void event_unused_42();
extern void event_flag();
extern void event_no_flag();
extern void event_part_effects();
extern void event_throw_camera();
extern void event_turn_flag();
extern void event_no_turn_flag();
extern void event_trail();
extern void event_wheels();
extern void event_no_wheels();
extern void event_recover();
extern void event_voice_if();

/* The commands in a motion's list, such as sounds and trails, by their number. run_events carries
   out those whose frame has come. */
void (*event_routines[])(int, int, Event **) = {
    event_end, event_flip_mirror, event_lie_down, event_push, event_sound, event_status, event_no_status,
    event_flip_status, event_hurt, event_voice,
    event_unused_10, event_next_on_buttons, event_unused_12, event_no_status_foe, event_turning, event_shake,
    event_face, event_hand, event_down_time, event_unused_19,
    event_unused_20, event_turn, event_unused_22, event_run_to_foe, event_stop, event_status2,
    event_no_status2, event_unused_27, event_unused_28, event_unused_29,
    event_unused_30, event_turn_round_body, event_down_extra, event_unused_33, event_unused_34,
    event_effect, event_unused_36, event_part_effect, event_unused_38, event_weapon,
    event_wall_hit, event_wall_jump, event_unused_42, event_flag, event_no_flag, event_part_effects,
    event_throw_camera, event_turn_flag, event_no_turn_flag, event_trail,
    event_wheels, event_no_wheels, event_recover, event_voice_if,
};

/* Runs the events of a move whose frame has come. */
void run_events(short k)
{
    Event *p = g->next_event;

    while (p != 0 && k >= p->at)
        event_routines[p->kind](k, p->at, &p);
    g->next_event = p;
}
