/* DATA 0x2797A4 */
/* What the arena shows

   all_walls_shown is 1 when walls are drawn from every side. The rest belongs to the chains on the
   walls of the stage ROOM_00, which swing after a blow: angle, direction and how often, for each
   wall. */

float wall_view_margin = 0;

unsigned char all_walls_shown = 0;

short chain_angles[5] = {0};

unsigned char chain_directions[] = {0, 0, 0, 0};

unsigned char chain_swings[] = {0, 0, 0, 0};
