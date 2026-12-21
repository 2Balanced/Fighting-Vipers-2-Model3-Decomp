/* FUNC 0x730C4 0x20 */
extern int D_2750B8;
extern unsigned char demo_state;

/* Film: waits for the textures. */
void demo_wait(void)
{
    if (D_2750B8 != 0)
        return;
    demo_state = 2;
}
