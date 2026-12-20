/* The test port of the graphics chips (boundary scan). */
#ifndef JTAG_H
#define JTAG_H

/* A bit that came back wrong. */
typedef struct ScanError {
    int pattern;                        /* 0x0 number of the test */
    unsigned int bit;                   /* 0x4 */
    unsigned int value;                 /* 0x8 what came back */
} ScanError;                            /* 0xC */

#endif
