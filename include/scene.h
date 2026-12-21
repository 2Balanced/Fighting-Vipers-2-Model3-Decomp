/* The film of the attract mode (demo_scenes, src/game/adv_demo.c): a list of scenes. Each has a fighter
   with a motion, a track of the camera, things and objects around the fighter, light and sliding
   texts. */
#ifndef SCENE_H
#define SCENE_H

#include "skeleton.h"

/* One curve of a track of the camera. A track has eight: the place, the point to look at, how wide the
   view is, and how far it is tilted. */
typedef struct {
    Key *keys;                          /* 0x0 */
    int *count;                         /* 0x4 */
} Track;                                /* 0x8 */

/* A model that stays where it is. */
typedef struct {
    Vec3 pos;                           /* 0x0 */
    float scale;                        /* 0xC */
    int by_fighter;                     /* 0x10 1: the texture depends on the fighter's side */
    unsigned short model;               /* 0x14 */
    unsigned short xang;                /* 0x16 */
    unsigned short yang;                /* 0x18 */
    unsigned short zang;                /* 0x1A */
} Thing;                                /* 0x1C */

/* The objects of a scene or a stage. */
typedef struct {
    int which;                          /* 0x0 a bit for each of the eight, 1 the first */
    short *models[8];                   /* 0x4 the body, its two rotors, and one more or 0 */
    struct Joint *joints[8];            /* 0x24 */
    float scale[8];                     /* 0x44 */
    unsigned short motion[8];           /* 0x64 */
} Group;                                /* 0x74 */

typedef struct {
    short turn_x;                       /* 0x0 */
    short turn_y;                       /* 0x2 */
    float ambient;                      /* 0x4 the light from everywhere */
} Light;                                /* 0x8 */

/* A text that slides over the picture. */
typedef struct {
    unsigned short text;                /* 0x0 its tile map */
    short x;                            /* 0x2 */
    short y;                            /* 0x4 */
    short step;                         /* 0x6 along x, each frame */
    unsigned short at;                  /* 0x8 the frame it comes */
    unsigned short frames;              /* 0xA how long it stays */
} Slide;                                /* 0xC */

typedef struct {
    int end;                            /* 0x0 -1 ends the list */
    Thing **things;                     /* 0x4 drawn with the stage */
    Thing **more;                       /* 0x8 drawn with the fighters */
    Group *group;                       /* 0xC */
    Light *lights;                      /* 0x10 one for each cut */
    unsigned short *cuts;               /* 0x14 the frames of the cuts, 999 ends them */
    Slide *slides;                      /* 0x18 */
    unsigned short nSlides;             /* 0x1C */
    unsigned short frames;              /* 0x1E */
    unsigned short fighter;             /* 0x20 15 none */
    unsigned short next;                /* 0x22 the fighter of the next scene */
    unsigned short motion;              /* 0x24 */
    unsigned short stage;               /* 0x26 */
    float ground;                       /* 0x28 height of the floor */
    float height;                       /* 0x2C of the fighter */
    Track *track;                       /* 0x30 of the camera (src/asm/camera.s) */
} Scene;                                /* 0x34 */

#endif
