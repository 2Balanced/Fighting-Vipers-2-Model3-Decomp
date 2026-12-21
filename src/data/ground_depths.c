/* DATA 0x292440 */
/* How deep the ground lies under the arena

   By stage. What lies around an arena is made of models in 6 by 6 squares (stage_list.s).
   ground_find_visible works out where the 7 by 7 corners of the squares are, this far below
   the floor, to find the squares that are in the picture. */

float ground_depths[27] = {0, 0.2, 0, 0.25, 0, 1.0, 1.0, 0.2, 1.0, 50.0, 0, 0, 1.0};
