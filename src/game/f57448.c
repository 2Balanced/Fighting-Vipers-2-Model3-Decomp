/* FUNC 0x57448 0x4C */
/* RODATA 0xB0EA8 */
/* DATA 0x2764EC */
#include "stage.h"

extern signed char stage_no;
extern int find_area(int, Area *, float, float);

extern Area western_breakables[];
extern Area ac_carrier_breakables[];
extern Area hangar_obstacles[];
extern Area museum_obstacles[];
extern AreaList obstacle_lists[];
extern Area store_breakables[];
extern Area hangar_breakables[];
extern Area room_00_obstacles[];
extern Area museum_breakables[];

/* What such a fighter knocks down, by stage: the areas and how many there are. */
AreaList breakable_lists[27] = {
    {0},
    {western_breakables, 11},
    {ac_carrier_breakables, 5},
    {hangar_obstacles},
    {museum_obstacles},
    {(Area *)obstacle_lists},
    {store_breakables, 6},
    {hangar_breakables, 6},
    {room_00_obstacles},
    {0},
    {0},
    {0},
    {museum_breakables, 4},
};

/* The names of the shapes, which nothing uses. */
char *cloth_shape_names[] = {"ball", "xy", "yz", "xz"};

/* The area of the stage where something is knocked down, -1 if there is none. x and y pass on to
   find_area in f1 and f2 untouched; player_meet_obstacles stores the result, which is find_area's
   (r3 is left as it is when n <= 0). */
int find_breakable(float x, float y)
{
    int i = stage_no;
    int n = breakable_lists[i].count;
    Area *p = breakable_lists[i].areas;

    if (n > 0)
        return find_area(n, p, x, y);
}
