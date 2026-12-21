/* RODATA 0xB1890 */
/* Strength of the computer player

   The level by difficulty (VERY EASY to VERY HARD) and by the number of the match. What a level
   means is in cpu_levels (cpu.s). */

/* By difficulty and by the number of the match. */
const signed char cpu_levels_by_match[][10] = {
    {0, 1, 3, 4, 6, 7, 9, 27, 25, 30},
    {1, 3, 5, 7, 9, 11, 13, 28, 27, 30},
    {2, 6, 8, 10, 13, 15, 18, 30, 28, 30},
    {3, 10, 13, 16, 19, 21, 24, 30, 29, 30},
    {6, 15, 18, 22, 24, 26, 28, 30, 30, 30},
};
