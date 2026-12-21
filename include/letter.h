/* The letters for entering a name (src/game/name_entry.c). */
#ifndef LETTER_H
#define LETTER_H

/* A model that turns. */
typedef struct {
    short model;                        /* 0x0 */
    unsigned short letter;              /* 0x2 */
} TurningLetter;                        /* 0x4 */

/* Two pictures. */
typedef struct {
    unsigned short *large;              /* 0x0 */
    unsigned short *small;              /* 0x4 */
    short letter;                       /* 0x8 */
} Letter;                               /* 0xC */

#endif
