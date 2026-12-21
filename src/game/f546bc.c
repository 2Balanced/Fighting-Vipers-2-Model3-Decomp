/* FUNC 0x546BC 0x38 */
extern unsigned char smooth_off, before_coma, after_coma_default, smooth_wait, smooth_paused;

/* How many frames it takes to go over from one motion into another: 6 from the last one, 8 into the
   stance. */
void fade_settings_init(void)
{
    unsigned char zero = 0;

    smooth_off = zero;
    before_coma = 6;
    after_coma_default = 8;
    smooth_wait = zero;
    smooth_paused = zero;
}
