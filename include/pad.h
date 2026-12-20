/* The buttons the way the menus and the debug windows read them: D_3179CC for player 1 and D_3179DC for
   player 2, filled by read_pads (src/asm/tilemap.s) with the same bits for both. 0x200 is up, 0x100
   down, 0x800 left, 0x400 right; 0x10 to 0x80 are the buttons, 1 and 2 start and the like. */
#ifndef PAD_H
#define PAD_H

typedef struct {
    int held;                           /* 0x0 */
    int repeated;                       /* 0x4 pressed, and again and again while held */
    int pressed;                        /* 0x8 */
    int released;                       /* 0xC */
} Pad;                                  /* 0x10 */

typedef struct {
    signed char delay;                  /* 0x0 frames until a held button begins to repeat */
    signed char rate;                   /* 0x1 frames between two repeats */
    signed char wait[10];               /* 0x2 */
    signed char count[10];              /* 0xC */
} PadRepeat;                            /* 0x16 */

#endif
