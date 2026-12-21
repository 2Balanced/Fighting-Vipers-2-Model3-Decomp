/* FUNC 0x39AFC 0x288 */
/* RODATA 0xA1178 */
#include "window.h"

extern Window *windows[];
extern int int_step;
extern float float_step;
extern float value_get_float(char *p, int *q, unsigned int type);
extern int value_get_int(char *p, int *q, unsigned int type);
extern void value_set_float(char *p, int *q, unsigned int type, float f);
extern void value_set_int(char *p, int *q, unsigned int type, int val);

/* Changes the value of the chosen line by d steps, large ones if fast, and keeps it within its
   bounds. */
void window_change_value(int id, int fast, int d)
{
    Window *p, *q;
    WindowLine *it;

    if (id == -1)
        return;
    p = windows[id];
    if (p->lines_of != 0)
        q = windows[p->lines_of];
    else
        q = p;
    it = &q->lines[p->top + p->chosen];
    if (it->step.i == 0)
        return;
    switch (it->shown) {
    case 0:
    case 1: {
        float s = it->step.f;
        float v;

        if (fast == 1)
            s *= float_step;
        s *= d;
        v = value_get_float(it->data, p->base, it->type) + s;
        if (it->bound != 0) {
            float hi = it->high.f;
            float lo = it->low.f;

            if (v > hi)
                v = hi;
            if (v < lo)
                v = lo;
        }
        value_set_float(it->data, p->base, it->type, v);
        break;
    }
    case 2: case 3: case 4: case 5: case 6: case 7: case 15: {
        int s = it->step.i;
        int v, hi, lo;

        if (fast == 1)
            s *= int_step;
        s *= d;
        v = value_get_int(it->data, p->base, it->type) + s;
        if (it->bound != 0) {
            if (it->bound == 1) {
                hi = it->high.i;
                lo = it->low.i;
            } else {
                hi = *it->high.p;
                lo = *it->low.p;
            }
            v = v <= hi ? v : hi;
            v = v >= lo ? v : lo;
        }
        value_set_int(it->data, p->base, it->type, v);
        break;
    }
    case 14: {
        int v = value_get_int(it->data, p->base, it->type);

        value_set_int(it->data, p->base, it->type, v ^ (1 << (0x1F - it->bound)));
        break;
    }
    case 16:
        break;
    }
}
