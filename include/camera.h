/* The record of the task "camera" (src/asm/camera.s), 0x500 bytes at 0x71B200 (camera_ptr). Names
   in small letters are the game's own, from its debug window CAMERA_INFO. */
#ifndef CAMERA_H
#define CAMERA_H

#include "vec.h"

struct Player;

typedef struct {
    int flag;                           /* 0x0 */
    void (*routine)(void);              /* 0x4 */
    signed char no;                     /* 0x8 */
    short xang;                         /* 0xA */
    short yang;                         /* 0xC */
    short zang;                         /* 0xE */
    Vec3 pos;                           /* 0x10 xpos, ypos, zpos */
    char pad1C[0x54 - 0x1C];
    float jump_ratio;                   /* 0x54 */
    Vec3 at;                            /* 0x58 the point it looks at */
    char pad64[0x74 - 0x64];
    float ypos_bias;                    /* 0x74 */
    float ypos_ratio;                   /* 0x78 */
    float dist_bias;                    /* 0x7C */
    float dist_ratio;                   /* 0x80 */
    char pad84[0xA0 - 0x84];
    float shake_x;                      /* 0xA0 how far the picture shakes sideways, and up and down; half as much
                                           every other frame */
    float shake_y;                      /* 0xA4 */
    char padA8[0xE2 - 0xA8];
    unsigned char cam_mode;             /* 0xE2 0 to 40, cam_mode_words has the names */
    char padE3[0xE8 - 0xE3];
    unsigned char old_mode;             /* 0xE8 the mode before a switch on the board put it into mode TEST */
    float view[12];                     /* 0xEC the view matrix */
    float view2[12];                    /* 0x11C the same for the second half of a split screen */
    char pad14C[0x29A - 0x14C];
    short view_ang;                     /* 0x29A how wide the view is */
    /* The track for a throw (modes NAGE_CAM_INIT and NAGE_CAMERA). */
    char pad29C[0x374 - 0x29C];
    short nage_last;                    /* 0x374 the last frame of it */
    unsigned short nage_flag;           /* 0x376 */
    unsigned char nage_no;              /* 0x378 which track */
    unsigned char nage_back;            /* 0x379 the mode to go back to */
    short nage_side;                    /* 0x37A 2 for the mirrored one */
    short nage_frame;                   /* 0x37C */
    struct Player *nage_rob;            /* 0x380 who throws */
    /* What the routine for tracks gives back. */
    char pad384[0x3CC - 0x384];
    Vec3 track_pos;                     /* 0x3CC */
    Vec3 track_at;                      /* 0x3D8 */
    char pad3E4[0x3E8 - 0x3E4];
    short track_view_ang;               /* 0x3E8 */
    short track_zang;                   /* 0x3EA */
    short track_frame;                  /* 0x3EC */
    char pad3EE[0x500 - 0x3EE];
} Camera;                               /* 0x500 */

#endif
