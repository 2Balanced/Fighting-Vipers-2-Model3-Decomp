/* The trail behind an arm or a leg that strikes: a strip between two edges, which follows the last
   places of the limb. */
#ifndef TRAIL_H
#define TRAIL_H

/* Eleven for each fighter (trail_records). */
typedef struct {
    int on;                             /* 0x0 */
    unsigned char frames;               /* 0x4 since it started */
    unsigned char length;               /* 0x5 of the strip, in frames */
    unsigned char bones[2];             /* 0x6 the matrices its edges follow */
    float edge1[3];                     /* 0x8 from the bone to the edge */
    float edge2[3];                     /* 0x14 */
    float points[2][34][3];             /* 0x20 */
} Trail;                                /* 0x350 */

/* The task "zanzou" (afterimage, 0x70EB00, zanzou_ptr). */
typedef struct {
    int flag;                           /* 0x0 */
    void (*routine)(void);              /* 0x4 */
    signed char no;                     /* 0x8 */
    char pad9[0x44 - 0x9];
    int place;                          /* 0x44 0 to 16: which points of the trails are written next */
    char pad48[0x100 - 0x48];
} TrailTask;                            /* 0x100 */

#endif
