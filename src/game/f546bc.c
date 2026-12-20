/* FUNC 0x546BC 0x38 */
extern unsigned char D_58FDAC, D_58FDAD, D_58FDAE, D_58FDAF, D_58FDB0;

/* How many frames it takes to go over from one motion into another: 6 from the last one, 8 into the
   stance. */
void fade_settings_init(void)
{
    unsigned char zero = 0;

    D_58FDAC = zero;
    D_58FDAD = 6;
    D_58FDAE = 8;
    D_58FDAF = zero;
    D_58FDB0 = zero;
}
