/* FUNC 0x6D3D0 0x18 */
extern unsigned char bookkeep_assignment[];

/* ADVERTISE SOUND: whether the attract mode plays sounds. */
void toggle_advertise_sound(void)
{
    bookkeep_assignment[0x2F] ^= 1;
}
