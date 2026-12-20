/* FUNC 0x418B0 0xB4 */
typedef struct {
    int a;
    int type;
} Rec;

extern int D_58FD4C;
extern void play_char_sound(int);
extern void play_stage_hit_sound(void);
extern void sound_play_game(int);

void F_418B0(short a, short b, Rec **pp)
{
    Rec *p = *pp;

    if (a == b && !(D_58FD4C & 0xC0000)) {
        if (p->type == 0xA02E15)
            play_char_sound(0);
        else if (p->type == 0xA02C04)
            play_char_sound(1);
        else if (p->type == 0xA02E08)
            play_stage_hit_sound();
        else
            sound_play_game(p->type);
    }
    p++;
    *pp = p;
}
