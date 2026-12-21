/* The debug windows. src/data/menus.s has the windows and their lines, with the same fields in
   include/window.inc; windows lists the windows by number, window_count is how many there are.
   Window 0 is the main menu. The open ones lie on each other in a pile, and the front one gets
   the buttons. */
#ifndef WINDOW_H
#define WINDOW_H

/* A step or a bound: of a whole number, of a broken one, or the place of the bound. */
typedef union {
    int i;
    float f;
    int *p;
} WindowValue;

typedef struct {
    char *name;                         /* 0x0 */
    int window;                         /* 0x4 the window that opens when the line is picked, or 0 */
    void *names;                        /* 0x8 the routine to call, or the list of names for the values */
    char *data;                         /* 0xC where the value is */
    WindowValue step;                   /* 0x10 how much the value changes at a time */
    WindowValue low;                    /* 0x14 its bounds, or where they are */
    WindowValue high;                   /* 0x18 */
    unsigned char type;                 /* 0x1C type of the value: value_get_int() */
    unsigned char bound;                /* 0x1D 0 no bounds, 1 low and high, 2 where they point; or the number of a
                                           bit */
    unsigned char shown;                /* 0x1E how it is shown: window_value_formats */
    unsigned char mode;                 /* 0x1F 1, 2, 9, 10 as a name; 3 bits, 4 the tasks, 0x10 a routine */
} WindowLine;                           /* 0x20 */

typedef struct Window {
    int *base;                          /* 0x0 added to the lines' addresses with type 0x10 and above */
    int lines_of;                       /* 0x4 the window whose lines this one shows, 0 for its own */
    void (*opened)();                   /* 0x8 called when the window is opened, */
    int (*front)();                     /* 0xC in every frame while it has the buttons, */
    void (*drawn)();                    /* 0x10 after it was drawn, */
    struct Window *(*closed)();         /* 0x14 and when it is closed */
    char *title;                        /* 0x18 */
    WindowLine *lines;                  /* 0x1C */
    char pad20[0x24 - 0x20];
    unsigned short no;                  /* 0x24 */
    unsigned short count;               /* 0x26 how many lines there are */
    unsigned char x;                    /* 0x28 */
    unsigned char y;                    /* 0x29 */
    unsigned char w;                    /* 0x2A columns */
    unsigned char h;                    /* 0x2B lines that fit in */
    unsigned char top;                  /* 0x2C the first line shown */
    unsigned char chosen;               /* 0x2D the chosen line, counted from top */
    unsigned char state;                /* 0x2E 0 closed, 1 open, 2 in front */
    unsigned char order;                /* 0x2F place in the pile, 1 the lowest */
    unsigned char moved;                /* 0x30 used while the pile is turned round */
    unsigned char column;               /* 0x31 where the values begin */
} Window;                               /* 0x34 */

/* What to call for a combination of buttons. */
typedef struct KeyCall {
    int buttons;                        /* 0x0 */
    int (*call)();                      /* 0x4 */
} KeyCall;                              /* 0x8 */

#endif
