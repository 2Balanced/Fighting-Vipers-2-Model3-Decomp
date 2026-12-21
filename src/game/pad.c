/* FUNC 0x3F5FC 0x25C */
/* DATA 0x274728 */

/* The players' buttons, with key repeat */

#include "pad.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char pad_repeat_1[], pad_repeat_2[];
extern Pad player_pads[];

void pad_repeat(PadRepeat *p, unsigned int *out, unsigned int press, unsigned int hold);

/* Sets up the buttons that repeat while they are held: the first time after 24 frames, then every 8. */
void pads_init(void)
{
    Pad *p;
    int i;

    for (i = 0; i < 10; i++) {
        (*(PadRepeat *)&pad_repeat_1).wait[i] = 0;
        (*(PadRepeat *)&pad_repeat_1).count[i] = 0;
    }
    for (i = 0; i < 10; i++) {
        (*(PadRepeat *)&pad_repeat_2).wait[i] = 0;
        (*(PadRepeat *)&pad_repeat_2).count[i] = 0;
    }
    (*(PadRepeat *)&pad_repeat_1).delay = 0x18;
    (*(PadRepeat *)&pad_repeat_2).delay = 0x18;
    (*(PadRepeat *)&pad_repeat_1).rate = 8;
    (*(PadRepeat *)&pad_repeat_2).rate = 8;
    p = &player_pads;
    p->repeated = 0;
    p[1].repeated = 0;
}

/* Sets after how many frames (a) and how often (b) a held button repeats. */
void pads_set_repeat(int a, int b)
{
    unsigned char *p = &pad_repeat_1;
    unsigned char *q = &pad_repeat_2;

    pads_init();
    p[0] = a;
    q[0] = a;
    p[1] = b;
    q[1] = b;
}

/* Adds the repeats of held buttons for both players. */
void pads_step(void)
{
    player_pads[0].repeated = 0;
    player_pads[1].repeated = 0;
    pad_repeat(pad_repeat_1, &player_pads[0].repeated, player_pads[0].pressed, player_pads[0].held);
    pad_repeat(pad_repeat_2, &player_pads[1].repeated, player_pads[1].pressed, player_pads[1].held);
}

/* The ten buttons that repeat while they are held. */
unsigned int pad_repeat_buttons[] = {1, 2, 16, 32, 64, 128, 256, 512, 1024, 2048};

/* The repeats of held buttons for one pad: press are the buttons just pressed, hold those held. */
void pad_repeat(PadRepeat *p, unsigned int *out, unsigned int press, unsigned int hold)
{
    int i;

    for (i = 0; i < 10; i++) {
        if (p->wait[i] < p->delay) {
            if (press & pad_repeat_buttons[i]) {
                *out |= pad_repeat_buttons[i];
                p->wait[i] = 0;
            } else if (hold & pad_repeat_buttons[i])
                p->wait[i]++;
            else
                p->wait[i] = 0;
        } else {
            if (press & pad_repeat_buttons[i]) {
                *out |= pad_repeat_buttons[i];
                p->wait[i] = 0;
            } else if (hold & pad_repeat_buttons[i])
                p->count[i]++;
            else
                p->wait[i] = 0;
            if (p->count[i] > p->rate) {
                *out |= pad_repeat_buttons[i];
                p->count[i] = 0;
            }
        }
    }
}
