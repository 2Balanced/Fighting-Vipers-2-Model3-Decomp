/* Skeletons and the motions that move them. A fighter has 64 bones and two more for what they hold,
   an object of the attract mode or of a stage has four. The tables give every bone as a Joint.
   skeleton_build makes the Nodes in memory from them: these hold the curves of the running motion, the
   place and the angles read from the curves, and where the matrix goes. */
#ifndef SKELETON_H
#define SKELETON_H

#include "vec.h"

/* A bone as it stands in the tables (src/data/skeletons.c, src/data/demo.c). Place, angles (radians) and
   scale count from the bone before it. */
typedef struct Joint {
    char *name;                         /* 0x0 */
    int level;                          /* 0x4 depth in the tree */
    int flag;                           /* 0x8 how its angles are read */
    int foot;                           /* 0xC 1 for the two feet */
    Vec3 pos;                           /* 0x10 */
    Vec3 ang;                           /* 0x1C */
    Vec3 scale;                         /* 0x28 */
    int count;                          /* 0x34 */
    unsigned char *list;                /* 0x38 the bones that hang on it (src/data/bone_children.c) */
} Joint;                                /* 0x3C */

/* A key of a curve. Between two keys the curve is a cubic. */
typedef struct Key {
    float t;                            /* 0x0 seconds, the frame divided by 30 */
    float in;                           /* 0x4 the slope before it */
    float out;                          /* 0x8 the slope after it */
    float v;                            /* 0xC */
} Key;                                  /* 0x10 */

/* A bone in memory. The six curves are the place along x, y, z and the angles about x, y, z. */
typedef struct Node {
    int no;                             /* 0x0 */
    char *name;                         /* 0x4 */
    int level;                          /* 0x8 */
    int flag;                           /* 0xC */
    int foot;                           /* 0x10 */
    int count;                          /* 0x14 how many bones hang on it */
    int nKeys[6];                       /* 0x18 */
    Vec3 rest_pos;                      /* 0x30 from the table */
    Vec3 rest_ang;                      /* 0x3C */
    struct Key *keys[6];                /* 0x48 0 where the motion has no curve */
    Vec3 pos;                           /* 0x60 now */
    short xang;                         /* 0x6C */
    short yang;                         /* 0x6E */
    short zang;                         /* 0x70 */
    float *mtx;                         /* 0x74 where its matrix goes, 0 if nobody needs it */
    struct Node *child[10];             /* 0x78 */
    struct Node *parent;                /* 0xA0 */
} Node;                                 /* 0xA4 */

/* A motion with its keys packed (CROM_MOTIONS, by number from 1 on). */
typedef struct {
    unsigned short *length;             /* 0x0 in frames */
    unsigned short *bones;              /* 0x4 for each bone with keys its number, then a bit for each of its curves
                                           that has some */
    unsigned short *counts;             /* 0x8 keys of each curve, without the first and the last */
    unsigned short *times;              /* 0xC the frames of those */
    unsigned char *kinds;               /* 0x10 two bits for each key: which slopes are given */
    float *values;                      /* 0x14 */
} MotionData;                           /* 0x18 */

/* Something that moves by a motion of its own (moving_objects, src/data/moving_objects.c): four
   bones with a model each. */
typedef struct Object {
    int on;                             /* 0x0 */
    float scale;                        /* 0x4 */
    int used;                           /* 0x8 keys in use */
    struct Key *keys;                   /* 0xC room for them */
    struct Joint *joints;               /* 0x10 */
    struct Node *nodes;                 /* 0x14 */
    short *models;                      /* 0x18 0 or less: none */
    unsigned short motion;              /* 0x1C */
    unsigned short frame;               /* 0x1E */
    unsigned short length;              /* 0x20 */
    float mtx[4][12];                   /* 0x24 */
} Object;                               /* 0xE4 */

/* What the debug window MOT_TEST shows, for each fighter (mot_test_1,
   mot_test_2). */
typedef struct {
    float frame;                        /* 0x0 */
    unsigned int motion;                /* 0x4 its number */
    short last;                         /* 0x8 the frame it stops at */
    short length;                       /* 0xA */
} MotionTest;                           /* 0xC */

#endif
