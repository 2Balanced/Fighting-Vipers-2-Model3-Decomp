/* RODATA 0xB1610 */
/* Places of both fighters on the selection screen

   Player 1 stands on the left, player 2 on the right, facing each other. A fighter that has
   just been chosen comes down from above (entry_land_fighters). select_start_x only goes into
   entry_start_x, which nothing reads. */

const float select_start_x[] = {-4.0, 4.0};

const float select_x[] = {-1.0, 1.0};

const unsigned short select_yang[] = {16384, 49152};

const int select_busy_bits[] = {1, 2};

const int select_busy_bits_2[] = {8, 16};
