/* FUNC 0x57494 0xD8 */
/* RODATA 0xB0EA0 */
#include "stage.h"

/* Which of n four-cornered areas holds the point, -1 if none does. */
int find_area(int n, Area *q, float x, float y)
{
    int j, i, k, id;
    float x0, y0, x1, y1;
    float *v;

    for (j = 0; j < n; j++) {
        id = q[j].no;
        v = q[j].v;
        k = 0;
        for (i = 0; i <= 3; i++) {
            x0 = v[(i * 2) & 7];
            y0 = v[(i * 2 + 1) & 7];
            x1 = v[(i * 2 + 2) & 7];
            y1 = v[(i * 2 + 3) & 7];
            if ((x - x0) * (y1 - y0) - (y - y0) * (x1 - x0) <= 0.0)
                k++;
        }
        if (k == 0)
            return id;
    }
    return -1;
}
