/* DATA 0x27966C */
#include "task.h"

/* State of the selection screen

   By player: the choice of the last frame, the costume and that of the last frame, a copy of the
   choice, a place nothing reads, and when the player decided. */

BytePair entry_last_cursors[] = {
    {0, 10},
    {0},
};

BytePair entry_costumes[] = {
    {0},
    {0},
};

BytePair entry_last_costumes[] = {
    {0},
    {0},
};

int D_279678 = 0;

BytePair entry_kept_cursors[] = {
    {0, 10},
    {0},
};

float entry_start_x[] = {-4.0, 4.0};

int entry_decide_times[] = {0};
