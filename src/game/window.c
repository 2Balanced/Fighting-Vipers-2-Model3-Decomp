/* FUNC 0x39224 0x2070 */
/* RODATA 0xA1130 */
/* DATA 0x2742E8 */

/* The debug windows */

#include "window.h"
#include "pad.h"
#include "task.h"
#include "player.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char viper_rank_drawn, board_switches, text_layer[];
extern Window *windows[];
extern Pad player_pads[];
extern int windows_open, window_front_no, window_top_no, int_step, task_count;
extern char window_title[], prj29p_fv2_03_27_00_59_text[];
extern unsigned int debug_switches;
extern int window_count;
extern KeyCall window_pick_keys[], window_line_keys[], window_move_keys[], window_value_keys[];
extern float float_step;
extern Task *task_works[][6];
extern TaskSetup task_setups[];

extern int sprintf(char *, const char *, ...);
extern int str_length(const char *);
extern void str_ncopy(char *, char *, int);
extern void store_motion_names(void);
extern void pads_init(void);
extern void pads_set_repeat(int, int);
extern void read_pads(void);
extern void pads_step(void);
extern void clear_text_layer(int);
extern void draw_text(char *, unsigned char *, int, int, int, int);

int value_get_int(char *, int *, unsigned int);
int value_get_bit(char *, int *, unsigned int, unsigned int);
float value_get_float(char *, int *, unsigned int);
void windows_check_switches(void);
void windows_call_front(void);
void windows_keys(Pad *);
int window_get_front(void);
int windows_count_open(void);
void window_draw_front(Window *);
void window_draw_back(void *);
void window_close_front();
void window_take_keys();
int window_call_by_keys(int, int, KeyCall *, unsigned int);
void windows_turn_pile();
void window_pick_line();
void window_line_up();
void window_line_down();
void window_move_up();
void window_move_down();
void window_move_left();
void window_move_right();
float value_get_float(char *p, int *q, unsigned int type);
int value_get_int(char *p, int *q, unsigned int type);
void value_set_float(char *p, int *q, unsigned int type, float f);
void value_set_int(char *p, int *q, unsigned int type, int val);
void str_fill_spaces(char *p, unsigned int n);
void str_pad(char *, unsigned int);
char *str_put_at_space(char *dst, char *src, unsigned int n);
void window_draw_bits(Window *, WindowLine *, char *);
void window_draw_line(WindowLine *, int, char *, int, int, int);
void window_frame_line(unsigned char *, unsigned int, int, unsigned char *);
int window_change_value(int id, int fast, int d);
int window_double_press(unsigned int a, unsigned int b, int *state, unsigned int *count, void (*fn)(void));
void window_draw(Window *p, int attr);
void window_draw_cursor(Window *o, int *p);
void window_draw_frame(Window *p, int a, unsigned char *s);
void window_draw_task_list(Window *p, int a, char *s);
void window_draw_task_times(Window *p, int a, char *s);
int window_get_top(void);
int window_open(int a, int idx);
int window_open_main(void);

char cursor_text[8] = "\034";

char *main_mode_name = 0;

char *sub_mode_name = 0;

int irq_interval_ticks = 0;

int irq_length_ticks = 0;

int frame_delay_ticks = 0;

int frame_length_ticks = 0;

int irq_last_start = 0;

int irq_start = 0;

int irq_end = 0;

unsigned int frame_start = 0;

int frame_end = 0;

/* The formats of numbers, by the way a line shows its value (shown). */
char *window_value_formats[] = {
    "%13.4f", "%13.8f", "%8d", "%8d", "%8x", "%08x", "%8X", "%08X", "", "", "", "", "",
};

char *window_bit_names[] = {"OFF", "ON "};

char window_cursor_text[4] = "\034";

char window_frame_back[8] = "\025\026\030\031\032\033";

/* A cross, character 15, for all six places of the frame. */
char window_frame_front[8] = "\017\017\017\017\017\017";

/* Switches of the debug windows

   windows_active is 1 while the debug windows run, windows_visible while they are drawn. The
   six counters belong to window_double_press, which looks for a button pressed twice. motion_names
   is the address of the list with the names of the motions in the data ROM
   (include/motions.inc). */

char *task_enable_names[] = {"DIS", "EN "};

int no_sub_mode_name = 0;

int windows_active = 0;

int windows_visible[] = {0, 0};

int window_take_pressed = 0;

int window_take_frames = 0;

int window_close_pressed = 0;

int window_close_frames = 0;

int window_open_pressed = 0;

int window_open_frames = 0;

void *motion_names = 0;

/* Nothing reads or writes it. The four zero bytes are no alignment, so the original had a variable
   here; an int is the simplest one that fits. */
int windows_unused_word = 0;

/* Closes all debug windows and opens the main menu. */
void windows_init(void)
{
    unsigned int i;

    store_motion_names();
    pads_init();
    pads_set_repeat(0x14, 1);
    for (i = 0; i < window_count; i++) {
        windows[i]->order = 0;
        windows[i]->no = i;
    }
    windows[0]->state = 2;
    windows[0]->order = 1;
    windows[0]->chosen = 1;
}

/* The debug windows of a frame: the keys of both players and the front window's routine. */
void windows_step(void)
{
    read_pads();
    pads_step();
    windows_check_switches();
    if (windows_active != 0) {
        windows_call_front();
        windows_keys(&player_pads[0]);
        windows_keys(&player_pads[1]);
        window_front_no = window_get_front();
        windows_open = windows_count_open();
        window_top_no = window_get_top();
    }
}

/* Draws the open windows, the lowest first. */
void windows_draw(void)
{
    unsigned int n = window_count;
    unsigned int i, j, k;
    Window *o;

    if (windows_visible[0] != 0) {
        sprintf(window_title, "%s.%s", main_mode_name, sub_mode_name);
        k = windows_count_open();
        for (i = 1; i <= k; i++) {
            for (j = 0; j < n; j++) {
                o = windows[j];
                if (o->order == i) {
                    if (o->state == 2)
                        window_draw_front(o);
                    else
                        window_draw_back(o);
                    if (o->drawn != 0)
                        o->drawn(o);
                    break;
                }
            }
        }
    }
}

/* Notes whether the debug windows take keys (bit of debug_switches) and whether they show (two
   switches of the board). */
void windows_check_switches(void)
{
    if (debug_switches & 0x20000000)
        windows_active = 1;
    else
        windows_active = 0;
    if ((board_switches & 0xC0) == 0xC0)
        windows_visible[0] = 1;
    else
        windows_visible[0] = 0;
}

/* Calls the front window's routine. */
void windows_call_front(void)
{
    int i = window_get_front();
    Window *o;

    if (i == -1)
        i = window_get_top();
    o = windows[i];
    if (o->front)
        o->front(o);
}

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

/* Calls the first routine of the list whose buttons are all down. Returns whether there was one. */
int window_call_by_keys(int a, int mask, KeyCall *list, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        if ((mask & list[i].buttons) == list[i].buttons) {
            list[i].call(a);
            return 1;
        }
    return 0;
}

/* Opens the window behind the chosen line, or calls the line's routine. */
void window_pick_line(int idx)
{
    Window *a, *b;
    WindowLine *e;
    int n, v;

    if (idx == -1)
        return;
    a = windows[idx];
    if (a->lines_of != 0)
        b = windows[a->lines_of];
    else
        b = a;
    n = b->count;
    e = b->lines + (a->chosen + a->top);
    v = e->window;
    if (n == 0)
        return;
    if (v != 0)
        window_open(idx, v);
    else if (e->names != 0 && e->shown == 0x10)
        ((void (*)())e->names)();
}

/* Opens window idx in front of window a (-1: the uppermost), which gives up the keys. */
int window_open(int a, int idx)
{
    Window *p, *q;

    if (windows_count_open() == 0) {
        p = windows[idx];
        p->state = 2;
        p->order = 1;
    } else {
        if (a == -1)
            a = window_get_top();
        p = windows[idx];
        q = windows[a];
        if (p->state != 0)
            q->order = p->order;
        q->state = 1;
        p->state = 2;
        p->order = windows_count_open();
    }
    if (p->opened)
        p->opened(p);
}

/* Brings the lowest window to the front; all others go one down. */
void windows_turn_pile(void)
{
    unsigned int n = windows_count_open();
    unsigned int i, j;
    Window *o;

    for (j = 0; j < window_count; j++)
        windows[j]->moved = 0;
    for (i = 1; i <= n; i++) {
        for (j = 0; j < window_count; j++) {
            o = windows[j];
            if (o->moved == 0 && o->order == i) {
                if (i == 1) {
                    o->state = 2;
                    o->order = n;
                    o->moved = 1;
                } else {
                    o->state = 1;
                    o->order = i - 1;
                    o->moved = 1;
                }
                break;
            }
        }
    }
}

/* Chooses the line above. */
void window_line_up(int idx)
{
    Window *p;

    if (idx == -1)
        return;
    p = windows[idx];
    if (p->top + p->chosen <= 0)
        return;
    if (p->chosen)
        p->chosen--;
    else
        p->top--;
}

/* Chooses the line below; at the edge of the window the list scrolls. The end of the list is that
   of the window whose lines this one shows (lines_of, or itself). What follows the branch (bge) is
   the if's own body: the condition is the opposite of the branch, as written here. */
void window_line_down(int idx)
{
    Window *p, *q;
    int b2d, b2c;

    if (idx == -1)
        return;
    p = windows[idx];
    if (p->lines_of != 0)
        q = windows[p->lines_of];
    else
        q = p;
    b2d = p->chosen;
    b2c = p->top;
    if (b2c + (unsigned char)b2d >= q->count - 1)
        return;
    if ((unsigned char)b2d < p->h - 1)
        p->chosen = b2d + 1;
    else
        p->top = b2c + 1;
}

/* Raises the value of the chosen line by one step. */
int window_value_up(int x)
{
    return window_change_value(x, 0, 1);
}

/* Raises the value of the chosen line by its large step. */
int window_value_up_fast(int a)
{
    return window_change_value(a, 1, 1);
}

/* Lowers the value of the chosen line by one step. */
int window_value_down(int x)
{
    return window_change_value(x, 0, -1);
}

/* Lowers the value of the chosen line by its large step. */
int window_value_down_fast(int a)
{
    return window_change_value(a, 1, -1);
}

/* Changes the value of the chosen line by d steps, large ones if fast, and keeps it within its
   bounds. */
int window_change_value(int id, int fast, int d)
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

/* Moves a window up. */
void window_move_up(int x)
{
    if (x != -1) {
        clear_text_layer(x);
        if (windows[x]->y != 0)
            windows[x]->y--;
    }
}

/* Moves a window down. */
void window_move_down(int i)
{
    Window *p;

    if (i != -1) {
        clear_text_layer(i);
        p = windows[i];
        if (p->y + p->h + 3 <= 0x3E)
            p->y++;
    }
}

/* Moves a window to the left. */
void window_move_left(int i)
{
    Window *o;

    if (i != -1) {
        clear_text_layer(i);
        o = windows[i];
        if (o->x != 0)
            o->x--;
    }
}

/* Moves a window to the right. */
void window_move_right(int idx)
{
    Window *p;

    if (idx != -1) {
        clear_text_layer(idx);
        p = windows[idx];
        if (p->x + p->w + 3 <= 0x3E)
            p->x++;
    }
}

/* Calls fn when a button is pressed twice within 30 frames. */
int window_double_press(unsigned int a, unsigned int b, int *state, unsigned int *count, void (*fn)(void))
{
    if (*state == 0) {
        if (a & b) {
            *state = 1;
            *count = 0;
        }
    } else {
        if (++*count > 30) {
            *state = 0;
            *count = 0;
        }
        if (a & b) {
            fn();
            *state = 0;
            *count = 0;
            return 1;
        }
    }
    return 0;
}

/* Closes the front window, unless it is the main menu; the next one in the pile comes to the front.
   clear_text_layer is called without the number that the four functions above pass (its own code
   takes none), so the call says it with a cast. */
void window_close_front(void)
{
    int i;
    Window *o;

    i = window_get_front();
    if (i != 0) {
        ((void (*)(void))clear_text_layer)();
        o = windows[i];
        o->state = 0;
        o->order = 0;
        if (o->closed)
            o = o->closed(o);
        i = window_get_top();
        if (i != -1)
        {
            o = windows[i];
            o->state = 2;
        }
    }
}

/* Gives the keys to the uppermost window again, or opens the main menu. */
void window_take_keys(void)
{
    Window *o;
    int i = window_get_top();

    if (i == -1) {
        o = windows[0];
        o->order = 1;
    } else {
        o = windows[i];
    }
    o->state = 2;
}

/* Opens the main menu. */
int window_open_main(void)
{
    return window_open(-1, 0);
}

/* The number of open windows. */
int windows_count_open(void)
{
    unsigned int i;
    int n = 0;

    for (i = 0; i < window_count; i++)
        if (windows[i]->state)
            n++;
    return n;
}

/* The number of the window that has the keys, or -1. */
int window_get_front(void)
{
    int i;

    for (i = 0; i < window_count; i++)
        if (windows[i]->state == 2)
            return i;
    return -1;
}

/* The number of the uppermost window, or -1. */
int window_get_top(void)
{
    int i;
    int best = 0;
    int idx = 0;

    for (i = 0; i < window_count; i++)
        if (best < windows[i]->order) {
            best = windows[i]->order;
            idx = i;
        }
    return best ? idx : -1;
}

/* Draws a window that does not have the keys. */
void window_draw_back(void *p)
{
    window_draw_frame(p, 0, window_frame_back);
    window_draw(p, 0);
}

/* Draws the window that has the keys, with its cursor. */
void window_draw_front(Window *o)
{
    Window *p;

    window_draw_frame(o, 0, window_frame_front);
    window_draw(o, 0);
    if (o->lines_of)
        p = windows[o->lines_of];
    else
        p = o;
    if (p->count)
        window_draw_cursor(o, 0);
}

unsigned int window_line_no = 0;

int windows_open = 0;

int window_front_no = 0;

int window_top_no = -1;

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

/* Draws the title and the lines of a window. */
void window_draw(Window *p, int attr)
{
    char s[0x80], buf[0x80];
    Window *q;
    WindowLine *it, *items;
    unsigned int i, k, n;

    if (p->lines_of != 0)
        q = windows[p->lines_of];
    else
        q = p;
    str_fill_spaces(s, 0x43);
    if (p->no == 0) {
        str_ncopy(s + 1, prj29p_fv2_03_27_00_59_text, p->w);
    } else {
        sprintf(buf, " (%d,%d)", p->x, p->y);
        str_ncopy(s + 1, p->title, 0x40);
        str_put_at_space(s + 1, buf, 0x40);
    }
    str_pad(s, p->w);
    draw_text(s + 1, text_layer, p->x + 1, p->y + 1, attr, 0);
    k = p->top;
    n = q->count;
    for (i = 0; i < p->h; i++, k++) {
        if (k < n) {
            items = q->lines;
            it = &items[k];
        }
        if (it->mode == 4) {
            if (it->type == 0) {
                window_draw_task_times(p, it, s);
                return;
            }
            window_draw_task_list(p, it, s);
            return;
        }
        if (it->mode == 3) {
            window_draw_bits(p, it, s);
            return;
        }
        str_fill_spaces(s, 0x43);
        if (k < n) {
            items = q->lines;
            window_line_no = k;
            it = &items[k];
            window_draw_line(it, i, s, p->w, (int)p->base, p->column);
        }
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 2 + i, attr, 0);
    }
}

/* Puts a line's name and value into the text p. */
void window_draw_line(WindowLine *it, int no, char *p, int w, int q, int len)
{
    char buf[0x50];
    char *d, *s, *fmt, *t;
    char **names;
    int n;

    d = p + len + 3;
    str_ncopy(p + 2, it->name, len);
    fmt = window_value_formats[it->shown];
    switch (it->shown) {
    case 0:
    case 1:
        sprintf(buf, fmt, value_get_float(it->data, (int *)q, it->type));
        str_ncopy(d - 5, buf, str_length(buf));
        break;
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
        sprintf(buf, fmt, value_get_int(it->data, (int *)q, it->type));
        str_ncopy(d, buf, str_length(buf));
        break;
    case 8:
    case 9:
    case 10:
        if (it->type <= 0xF)
            s = it->data;
        else if (it->type <= 0x1F)
            s = it->data + q;
        else
            s = it->data + *(int *)q;
        if (it->shown == 8) {
            n = 0x40 - len;
        } else if (it->shown == 10) {
            n = 0x40 - len;
            d = p + 2;
        } else {
            n = str_length(s);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
        }
        str_ncopy(d, s, n);
        break;
    case 11:
    case 12:
    case 13:
        if (it->type <= 0xF)
            s = *(char **)it->data;
        else if (it->type <= 0x1F)
            s = *(char **)(it->data + q);
        else
            s = *(char **)(it->data + *(int *)q);
        if (it->shown == 11) {
            n = 0x40 - len;
        } else if (it->shown == 13) {
            n = 0x40 - len;
            d = p + 2;
        } else {
            n = str_length(s);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
        }
        str_ncopy(d, s, n);
        break;
    case 14:
        str_ncopy(d, window_bit_names[value_get_bit(it->data, (int *)q, it->type, it->bound)], 3);
        break;
    case 15:
        switch (it->mode) {
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
        case 8:
            break;
        case 1:
            n = value_get_int(it->data, (int *)q, it->type);
            names = it->names;
            str_ncopy(d, names[n], 0x40 - len);
            break;
        case 9:
            n = value_get_int(it->data, (int *)q, it->type);
            names = it->names;
            t = names[n];
            n = str_length(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            str_ncopy(d, t, n);
            break;
        case 2:
            n = value_get_int(it->data, (int *)q, it->type);
            names = *(char ***)it->names;
            str_ncopy(d, names[n], 0x40 - len);
            break;
        case 10:
            n = value_get_int(it->data, (int *)q, it->type);
            names = *(char ***)it->names;
            t = names[n];
            n = str_length(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            str_ncopy(d, t, n);
            break;
        }
        break;
    case 16:
        break;
    }
}

/* Makes p a text of n spaces. */
void str_fill_spaces(char *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        p[i] = 0x20;
    p[i] = 0;
}

/* Bit number bit (0 is the highest) of the value at p. */
int value_get_bit(char *p, int *q, unsigned int type, unsigned int bit)
{
    return (value_get_int(p, q, type) >> (31 - bit)) & 1;
}

/* Reads the number at p as a byte, half or word. From type 0x10 on p is an offset from q, from 0x20
   on from what q points to. */
int value_get_int(char *p, int *q, unsigned int type)
{
    int v = 0;

    if (type >= 0x20) {
        type -= 0x20;
        p += *q;
    } else if (type >= 0x10) {
        type -= 0x10;
        p += (int)q;
    }
    switch (type) {
    case 0: v = *(signed char *)p; break;
    case 1: v = *(short *)p; break;
    case 2: v = *(int *)p; break;
    case 3: break;
    case 4: break;
    case 5: break;
    }
    return v;
}

/* Reads a float or a double at p, which is meant as in value_get_int. */
float value_get_float(char *p, int *q, unsigned int type)
{
    float v = 0;

    if (type >= 0x20) {
        type -= 0x20;
        p += *q;
    } else if (type >= 0x10) {
        type -= 0x10;
        p += (int)q;
    }
    switch (type) {
    case 0:
    case 1:
    case 2:
        break;
    case 3:
        v = *(float *)p;
        break;
    case 4:
        v = *(double *)p;
        break;
    case 5:
        break;
    }
    return v;
}

/* Writes the number at p, which is meant as in value_get_int. */
void value_set_int(char *p, int *q, unsigned int type, int val)
{
    if (type >= 0x20) {
        type -= 0x20;
        p += *q;
    } else if (type >= 0x10) {
        type -= 0x10;
        p += (int)q;
    }
    switch (type) {
    case 0: *(signed char *)p = val; break;
    case 1: *(short *)p = val; break;
    case 2: *(int *)p = val; break;
    case 3: break;
    case 4: break;
    case 5: break;
    }
}

/* Writes a float or a double at p, which is meant as in value_get_int. */
void value_set_float(char *p, int *q, unsigned int type, float f)
{
    if (type >= 0x20) {
        type -= 0x20;
        p += *q;
    } else if (type >= 0x10) {
        type -= 0x10;
        p += (int)q;
    }
    switch (type) {
    case 0:
    case 1:
    case 2:
    case 5:
        break;
    case 3:
        *(float *)p = f;
        break;
    case 4:
        *(double *)p = f;
        break;
    }
}

/* Draws the frame of a window from the six characters s. */
void window_draw_frame(Window *p, int a, unsigned char *s)
{
    unsigned char buf[0x80];
    int x, y;

    window_frame_line(buf, p->w, 0, s);
    x = p->x;
    y = p->y;
    draw_text(buf, text_layer, x, y, a, 0);
    window_frame_line(buf, p->w, 1, s);
    draw_text(buf, text_layer, x, y + (p->h + 2), a, 0);
    buf[0] = s[1];
    buf[1] = 0;
    x = p->x;
    for (y = p->y + 1; y < p->y + p->h + 2; y++) {
        draw_text(buf, text_layer, x, y, a, 0);
        draw_text(buf, text_layer, x + p->w + 1, y, a, 0);
    }
}

/* Fills a text up with spaces to n characters. The end is put one further on, so character n stays as
   it was. */
void str_pad(char *s, unsigned int n)
{
    unsigned int i;

    for (i = 0; s[i]; i++)
        ;
    for (; i < n; i++)
        s[i] = 0x20;
    s[n + 1] = 0;
}

/* Copies src over dst from dst's first space or terminator on, at most
   n + 1 characters, stopping before src's terminator (none is written);
   returns dst. Written with gotos, like str_nappend after it. */
char *str_put_at_space(char *dst, char *src, unsigned int n)
{
    unsigned int i = 0, j = 0;
    char c;

top:
    c = dst[i];
    if (c == ' ')
        goto copy;
    if (c == 0)
        goto copy;
    i++;
    goto top;
copy:
    if (j > n)
        return dst;
    c = src[j];
    if (c == 0)
        return dst;
    dst[i] = c;
    i++;
    j++;
    goto copy;
}

/* Appends src to the end of dst, copying at most n + 1 characters and stopping after src's
   terminator; returns dst. Nothing calls it. Written with gotos: every other loop form gets its test
   copied to the bottom. */
char *str_nappend(char *dst, char *src, unsigned int n)
{
    unsigned int i = 0, j = 0;
    char c;

top:
    if (dst[i] != 0) {
        i++;
        goto top;
    }
copy:
    if (j > n)
        return dst;
    c = src[j];
    dst[i] = c;
    if (c == 0)
        return dst;
    i++;
    j++;
    goto copy;
}

/* Makes the upper or the lower edge of a frame. */
void window_frame_line(unsigned char *dst, unsigned int n, int flag, unsigned char *src)
{
    unsigned int i;
    unsigned char a, b;

    for (i = 1; i < n + 1; i++)
        dst[i] = src[0];
    if (flag == 0)
        a = src[2];
    else
        a = src[4];
    if (flag == 0)
        b = src[3];
    else
        b = src[5];
    dst[0] = a;
    dst[i++] = b;
    dst[i] = 0;
}

/* Draws the mark in front of the chosen line. */
void window_draw_cursor(Window *o, int *p)
{
    draw_text(window_cursor_text, text_layer, o->x + 1, o->y + o->chosen + 2, p, 0);
}

/* Shows a word as a list of names, one for each bit that is set. */
void window_draw_bits(Window *p, WindowLine *q, char *s)
{
    char **names = q->names;
    unsigned int m = 0x80000000;
    unsigned int m2 = 0x8000;
    unsigned int i = 0;
    int bits = value_get_int(q->data, p->base, q->type);

    for (i = 0; i < 16; i++, m >>= 1, m2 >>= 1) {
        str_fill_spaces(s, 0x43);
        if (m & bits) {
            char *t = names[i];
            unsigned int n = str_length(t);

            if (n < 12)
                n = 12;
            str_ncopy(s + 2, t, n);
        }
        if (m2 & bits) {
            char *t = names[i + 16];
            unsigned int n = str_length(t);

            if (n < 12)
                n = 12;
            str_ncopy(s + 0xF, t, n);
        }
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + p->chosen + 2 + i, 0, 0);
    }
}

/* Shows the tasks with their state and their times. */
void window_draw_task_times(Window *p, int a, char *s)
{
    char buf[0x80];
    int i;
    Task *o;
    char *t;

    for (i = 0; i < task_count; i++) {
        o = task_works[i][0];
        if (o->flag & 1)
            t = task_enable_names[1];
        else
            t = task_enable_names[0];
        sprintf(s + 2, "%s", task_setups[i].name);
        sprintf(buf, " %s %5d%5d%5d", t, o->time, o->average, o->longest);
        str_pad(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 4 + i, 0, 0);
    }
}

/* Shows the tasks with their state, work area and stack. */
void window_draw_task_list(Window *p, int a, char *s)
{
    char buf[0x80];
    int i;
    Task *o;
    char *t;

    for (i = 0; i < task_count; i++) {
        o = task_works[i][0];
        if (o->flag & 1)
            t = task_enable_names[1];
        else
            t = task_enable_names[0];
        sprintf(s + 2, "%s", task_setups[i].name);
        sprintf(buf, " %s %6X %4X %6X %6X", t, (int)task_setups[i].work, task_setups[i].size, o->stack,
                o->matrix_stack);
        str_pad(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 4 + i, 0, 0);
    }
}
