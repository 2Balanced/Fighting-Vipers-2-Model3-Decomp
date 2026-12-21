/* FUNC 0x736E4 0x3C */
extern int mode_timer;
extern unsigned char demo_state;
extern void demo_end(void);

/* Film, the state adv_demo_title: waits for the timer, then ends the film. */
void demo_title(void)
{
    if (mode_timer <= 0) {
        demo_state = 4;
        demo_end();
    }
}
