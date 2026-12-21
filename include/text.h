/* Texts that the pages of the test mode write with draw_text(). */
#ifndef TEXT_H
#define TEXT_H

typedef struct {
    signed char x;                      /* 0x0 column and row */
    signed char y;                      /* 0x1 */
    char *text;                         /* 0x4 */
} TextLine;                             /* 0x8 */

/* A line of the menu of the test mode (test_menu_lines). */
typedef struct {
    signed char x;                      /* 0x0 */
    signed char y;                      /* 0x1 */
    char *text;                         /* 0x4 */
    short next;                         /* 0x8 the page it leads to, -1 ends the test mode */
} MenuLine;                             /* 0xC */

/* Where a page shows whether a button is pressed (input_test_switches). */
typedef struct {
    signed char x;                      /* 0x0 */
    signed char y;                      /* 0x1 */
    unsigned int mask;                  /* 0x4 its bit */
} SwitchLine;                           /* 0x8 */

/* Two lines of text that come in from both sides: the column of each. */
typedef struct SlidingTexts {
    short left;                         /* 0x0 */
    short right;                        /* 0x2 */
} SlidingTexts;                         /* 0x4 */

#endif
