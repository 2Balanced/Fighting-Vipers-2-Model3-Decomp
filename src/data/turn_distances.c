/* DATA 0x274A00 */
/* Distances for turning to the opponent

   player_set_foe_info turns a fighter only when the two are at least reendir_gnd apart. While
   one of them is in the air, the signs of who faces whom stay as they are nearer than
   facing_dist. mot_test_count is the number of motions. */

float reendir_gnd = 0.6;

float facing_dist = 0.5;

int mot_test_first = 0;

int mot_test_count = 0;
