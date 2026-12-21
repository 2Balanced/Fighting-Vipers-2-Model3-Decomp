/* FUNC 0x482AC 0x30 */
extern int remain_ctr;
extern float stage_x;
extern float max_distance_0, max_distance_1, max_distance_2;

/* The entry calc_deb_sink_max_clear of the debug windows: sets the largest distances ever measured
   back to that of the walls. */
void calc_deb_sink_max_clear(void)
{
    remain_ctr = 0;
    max_distance_0 = stage_x;
    max_distance_1 = stage_x;
    max_distance_2 = stage_x;
}
