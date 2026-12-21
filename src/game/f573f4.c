/* FUNC 0x573F4 0x54 */
/* DATA 0x276414 */
#include "stage.h"

extern signed char stage_no;
extern int find_area(int, Area *, float, float);

extern Area western_obstacles[];
extern Area ac_carrier_obstacles[];
extern Area room_00_obstacles[];
extern Area great_bm_obstacles[];
extern Area furnace_obstacles[];
extern Area store_obstacles[];
extern Area hangar_obstacles[];
extern Area capsule_obstacles[];
extern Area museum_obstacles[];

/* What stops a fighter who flies out of the arena, by stage: the areas and how many there are. */
AreaList obstacle_lists[27] = {
    {0},
    {western_obstacles, 10},
    {ac_carrier_obstacles, 3},
    {room_00_obstacles, 17},
    {great_bm_obstacles},
    {furnace_obstacles, 10},
    {store_obstacles, 18},
    {hangar_obstacles, 8},
    {capsule_obstacles, 12},
    {0},
    {0},
    {0},
    {museum_obstacles, 20},
};

/* The area of the stage that stops a fighter at this place, -1 if none does. x and y pass on to
   find_area in f1 and f2 untouched. */
int find_obstacle(float x, float y)
{
    int i = stage_no;
    int n = obstacle_lists[i].count;
    Area *p = obstacle_lists[i].areas;

    if (n <= 0)
        return -1;
    return find_area(n, p, x, y);
}
