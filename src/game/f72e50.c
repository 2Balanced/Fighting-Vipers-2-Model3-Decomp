/* FUNC 0x72E50 0x3C */
/* DATA 0x2928C8 */
extern unsigned char demo_state;

extern void demo_start();
extern void demo_wait();
extern void demo_play();
extern void demo_title();
extern void demo_end();

/* The routines of the demo's five states. */
void (*demo_states[])(void) = {demo_start, demo_wait, demo_play, demo_title, demo_end};

/* Runs the film of the attract mode. */
void demo_step(void)
{
    demo_states[demo_state]();
}
