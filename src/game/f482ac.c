/* FUNC 0x482AC 0x30 */
extern int D_274964;
extern float D_5813F8;
extern float D_274958, D_27495C, D_274960;

/* The entry calc_deb_sink_max_clear of the debug windows: sets the largest distances ever measured
   back to that of the walls. */
void calc_deb_sink_max_clear(void)
{
    D_274964 = 0;
    D_274958 = D_5813F8;
    D_27495C = D_5813F8;
    D_274960 = D_5813F8;
}
