/* Things that swing: the cloth and ribbons of some fighters (swinging_parts, src/game/cloth.c) and the wind.
   Their models are RAM objects, copies in polygon RAM whose points and normals are worked out anew
   every frame (src/asm/parts.s). */
#ifndef CLOTH_H
#define CLOTH_H

#include "vec.h"

/* A ball, or a cylinder along one of the axes. */
typedef struct {
    float x;                            /* 0x0 the middle; a cylinder has no place on its axis */
    float y;                            /* 0x4 */
    float z;                            /* 0x8 */
    float r;                            /* 0xC radius */
    float from;                         /* 0x10 where the cylinder begins and ends */
    float to;                           /* 0x14 */
} Shape;                                /* 0x18 */

/* A part of the body that cloth cannot go through. */
typedef struct {
    short kind;                         /* 0x0 0 a ball; 1, 2, 3 a cylinder along z, x, y; 4 ends the list */
    short bone;                         /* 0x2 whose matrix it goes with */
    Shape shape;                        /* 0x4 */
} Solid;                                /* 0x1C */

/* How a piece of cloth hangs and swings. */
typedef struct {
    short model;                        /* 0x0 */
    unsigned char bone;                 /* 0x2 */
    unsigned char ring;                 /* 0x3 1: its sides close to a ring */
    float stiffness;                    /* 0x4 */
    float damping;                      /* 0x8 how much of its speed a point keeps */
    float weight;                       /* 0xC */
    float reach;                        /* 0x10 the farthest two points next to each other can be apart */
    Solid *solids;                      /* 0x14 */
} Swing;                                /* 0x18 */

/* Worked out when a RAM object is loaded. */
typedef struct Neighbours {
    char pad0[0x10 - 0x0];
    float *lengths;                     /* 0x10 from each point to the next ones */
    float *normals;                     /* 0x14 */
    char pad18[0x1C - 0x18];
} Neighbours;                           /* 0x1C */

/* Two fighters have 16 each (cloth_objects). */
typedef struct {
    char pad0[0x28 - 0x0];
    short size;                         /* 0x28 words of its polygons, 0: there is none */
    short count;                        /* 0x2A of its points */
    char pad2C[0x2E - 0x2C];
    short kind;                         /* 0x2E how it is worked out: 2, 3 for hair and cloth */
    int vram;                           /* 0x30 where its polygons go */
    int *polygons;                      /* 0x34 */
    char pad38[0x3C - 0x38];
    Vec3 *source;                       /* 0x3C the points of the model */
    Vec3 *points;                       /* 0x40 where they are now */
    char pad44[0x54 - 0x44];
    struct Neighbours *neighbours;      /* 0x54 */
    float mtx[12];                      /* 0x58 */
    short columns;                      /* 0x88 */
    short rows;                         /* 0x8A */
    char pad8C[0x98 - 0x8C];
    short tex_size;                     /* 0x98 for kind 3, polygons whose texture moves: the low 6 bits of
                                           the fourth word of each polygon's head */
    short tex_time;                     /* 0x9A counts the frames */
    short tex_x;                        /* 0x9C added to the texture coordinates of each point */
    short tex_y;                        /* 0x9E */
} RamObject;                            /* 0xA0 */

/* The work area of the task "osage" (0x70E800, osage_ptr), with the names of the debug window
   OSAGE. */
typedef struct {
    int flag;                           /* 0x0 1 stop_sw, 2 emipatch, 4 init1, 8 init0, 0x40000000 disp_coli */
    char pad4[0x44 - 0x4];
    Vec3 wind;                          /* 0x44 */
    float rad;                          /* 0x50 */
    float cycle;                        /* 0x54 */
    float bias;                         /* 0x58 */
    float ratio;                        /* 0x5C */
    char pad60[0x64 - 0x60];
    float cycle2;                       /* 0x64 */
    float bias2;                        /* 0x68 */
    float ratio2;                       /* 0x6C */
    unsigned short xang;                /* 0x70 */
    unsigned short yang;                /* 0x72 */
    float air_reg;                      /* 0x74 how much the air slows things down */
} Wind;                                 /* 0x78 */

#endif
