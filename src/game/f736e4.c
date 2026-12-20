/* FUNC 0x736E4 0x3C */
extern int D_58FD54;
extern unsigned char D_580E08;
extern void demo_end(void);

/* Film, the state adv_demo_title: waits for the timer, then ends the film. */
void demo_title(void)
{
    if (D_58FD54 <= 0) {
        D_580E08 = 4;
        demo_end();
    }
}
