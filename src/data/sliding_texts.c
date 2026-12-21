/* DATA 0x279640 */
#include "text.h"

/* Texts that slide in from both sides

   slide_lines_state is 0 while they come in, 1 while they stand, 2 while they leave.
   slide_lines_columns has the columns of both; they start outside the screen. */

unsigned char sudden_death_noted = 0;

unsigned char slide_lines_state = 0;

SlidingTexts slide_lines_columns = {-24, 66};
