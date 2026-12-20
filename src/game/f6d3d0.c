/* FUNC 0x6D3D0 0x18 */
extern unsigned char D_120520[];

/* ADVERTISE SOUND: whether the attract mode plays sounds. */
void toggle_advertise_sound(void)
{
    D_120520[0x2F] ^= 1;
}
