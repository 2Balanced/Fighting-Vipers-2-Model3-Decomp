/* FUNC 0x394FC 0x194 */
/* DATA 0x2743B4 */
#include "pad.h"
#include "window.h"

extern Window *windows[];
extern int window_take_pressed, window_take_frames, window_close_pressed, window_close_frames,
    window_open_pressed, window_open_frames;
extern int window_get_front(void);
extern void window_close_front(), window_take_keys(), window_open_main();
extern int window_double_press(int, int, int *, int *, void (*)());
extern int window_call_by_keys(int, int, KeyCall *, unsigned int);

extern void windows_turn_pile();
extern void window_pick_line();
extern void window_line_up();
extern void window_line_down();
extern void window_move_up();
extern void window_move_down();
extern void window_move_left();
extern void window_move_right();
extern void window_value_up_fast();
extern void window_value_down_fast();
extern void window_value_up();
extern void window_value_down();

KeyCall window_pick_keys[] = {
    {16, windows_turn_pile},
    {64, window_pick_line},
};

KeyCall window_line_keys[] = {
    {512, window_line_up},
    {256, window_line_down},
};

KeyCall window_move_keys[] = {
    {640, window_move_up},
    {384, window_move_down},
    {2176, window_move_left},
    {1152, window_move_right},
};

KeyCall window_value_keys[] = {
    {1184, window_value_up_fast},
    {2208, window_value_down_fast},
    {1056, window_value_up},
    {2080, window_value_down},
};

/* Does what a player's buttons ask of the windows. */
void windows_keys(Pad *p)
{
    int n = window_get_front();
    int m;

    if (n >= 0) {
        if (p->pressed & 2)
            windows[n]->state = 1;
        if (window_double_press(p->pressed, 0x20, &window_close_pressed, &window_close_frames,
                                window_close_front) != 0)
            return;
    } else {
        if (window_double_press(p->pressed, 0x10, &window_open_pressed, &window_open_frames,
                                window_open_main) != 0)
            return;
        window_double_press(p->pressed, 0x40, &window_take_pressed, &window_take_frames, window_take_keys);
        return;
    }
    if (window_call_by_keys(n, p->pressed, window_pick_keys, 2) != 0)
        return;
    if (p->held & 0x20) {
        m = p->repeated;
        m |= 0x20;
        if (p->held & 0x80)
            m |= 0x80;
        if (window_call_by_keys(n, m, window_value_keys, 4) != 0)
            return;
    }
    if (p->held & 0x80)
        window_call_by_keys(n, p->repeated | 0x80, window_move_keys, 4);
    else
        window_call_by_keys(n, p->repeated, window_line_keys, 2);
}
