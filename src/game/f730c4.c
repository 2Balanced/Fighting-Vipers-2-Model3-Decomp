/* FUNC 0x730C4 0x20 */
extern int D_2750B8;
extern unsigned char D_580E08;

/* Film: waits for the textures. */
void demo_wait(void)
{
    if (D_2750B8 != 0)
        return;
    D_580E08 = 2;
}
