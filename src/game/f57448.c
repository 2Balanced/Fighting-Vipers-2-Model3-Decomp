/* FUNC 0x57448 0x4C */
/* RODATA 0xB0EA8 */
/* DATA 0x2764EC */
#include "stage.h"

extern signed char stage_no;
extern int find_area(int, Area *, float, float);

extern Area D_275280[];
extern Area D_275478[];
extern Area D_275940[];
extern Area D_275F4C[];
extern AreaList obstacle_lists[];
extern Area D_275DC0[];
extern Area D_275A60[];
extern Area D_2756DC[];
extern Area D_27621C[];

/* What such a fighter knocks down, by stage: the areas and how many there are. */
AreaList breakable_lists[27] = {
    {0},
    {D_275280, 11},
    {D_275478, 5},
    {D_275940},
    {D_275F4C},
    {(Area *)obstacle_lists},
    {D_275DC0, 6},
    {D_275A60, 6},
    {D_2756DC},
    {0},
    {0},
    {0},
    {D_27621C, 4},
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
