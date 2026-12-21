/* RODATA 0xA12D8 */
/* The tile set of each fighter

   One row for each costume, one column for each fighter. The sets of both players are loaded
   side by side, player 1 at tile 0x2C0 and player 2 at tile 0x2D0. */

/* The number of the tile set, by costume and fighter. */
const unsigned short fighter_name_tiles[][16] = {
    {33, 35, 38, 39, 41, 43, 45, 47, 49, 49, 51, 53, 55, 55, 57, 49},
    {34, 36, 37, 40, 42, 44, 46, 48, 50, 49, 52, 54, 56, 56, 58, 49},
};
