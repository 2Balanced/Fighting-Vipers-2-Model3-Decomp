/* FUNC 0x730C4 0x20 */
extern int tex_send_flag;
extern unsigned char demo_state;

/* Film: waits for the textures. */
void demo_wait(void)
{
    if (tex_send_flag != 0)
        return;
    demo_state = 2;
}
