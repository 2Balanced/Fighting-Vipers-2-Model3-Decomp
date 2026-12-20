/* DATA 0x274A00 */
/* Distances for turning to the opponent

   player_set_foe_info turns a fighter only when the two are at least this far apart: D_274A00,
   or D_274A04 while one of them is down. D_274A0C is the number of motions. */

float D_274A00 = 0.6;

float D_274A04 = 0.5;

int D_274A08 = 0;

int D_274A0C = 0;
