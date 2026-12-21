/* FUNC 0x418B0 0xB4 */
#include "move.h"

extern int main_mode_mask;
extern void play_char_sound(int);
extern void play_stage_hit_sound(void);
extern void sound_play_game(int);

/* Event 4: plays a sound; three of them depend on the fighter or the stage. */
void event_sound(short a, short b, SoundEvent **pp)
{
    SoundEvent *p = *pp;

    if (a == b && !(main_mode_mask & 0xC0000)) {
        if (p->code == 0xA02E15)
            play_char_sound(0);
        else if (p->code == 0xA02C04)
            play_char_sound(1);
        else if (p->code == 0xA02E08)
            play_stage_hit_sound();
        else
            sound_play_game(p->code);
    }
    p++;
    *pp = p;
}
