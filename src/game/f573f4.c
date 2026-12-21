/* FUNC 0x573F4 0x54 */
/* DATA 0x276414 */
#include "stage.h"

extern signed char stage_no;
extern int find_area(int, Area *, float, float);

extern Area D_275118[];
extern Area D_27540C[];
extern Area D_2756DC[];
extern Area D_275E98[];
extern Area D_2762AC[];
extern Area D_275B38[];
extern Area D_275940[];
extern Area D_27552C[];
extern Area D_275F4C[];

/* What stops a fighter who flies out of the arena, by stage: the areas and how many there are. */
AreaList obstacle_lists[27] = {
    {0},
    {D_275118, 10},
    {D_27540C, 3},
    {D_2756DC, 17},
    {D_275E98},
    {D_2762AC, 10},
    {D_275B38, 18},
    {D_275940, 8},
    {D_27552C, 12},
    {0},
    {0},
    {0},
    {D_275F4C, 20},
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
