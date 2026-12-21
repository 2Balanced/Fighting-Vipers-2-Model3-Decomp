/* The stages (stage_records, src/data/stages.s) and what lies around the
   ring. */
#ifndef STAGE_H
#define STAGE_H

/* The record of a stage; cur_stage has that of the running one. */
typedef struct {
    int w0;                             /* 0x0 3 in all */
    char *name;                         /* 0x4 */
    short *models;                      /* 0x8 drawn as parts */
    int *sounds;                        /* 0xC */
    void (*start)(void);                /* 0x10 for a new match or a replay */
    void (*start_round)(void);          /* 0x14 */
    void (*draw)(void);                 /* 0x18 after the parts */
    void (*draw_before)(void);          /* 0x1C */
    int *effects;                       /* 0x20 */
    int *fence;                         /* 0x24 what effect 8 needs */
    float *wind;                        /* 0x28 the same for all (wind_settings), nothing reads these two */
    float *wind2;                       /* 0x2C */
    float half_width;                   /* 0x30 of the ring */
    float drop;                         /* 0x34 how much lower the ground outside is */
    float fence_height;                 /* 0x38 */
    float hang_height;                  /* 0x3C where a fighter who comes down on a wall hangs on it: how high */
    float hang_width;                   /* 0x40 and how far outside the ring */
    float light;                        /* 0x44 */
    float ambient;                      /* 0x48 */
    float fog_ambient;                  /* 0x4C */
    float fog_density;                  /* 0x50 */
    float fog_attenuation;              /* 0x54 */
    float fog_offset;                   /* 0x58 */
    float gravity;                      /* 0x5C */
    short light_xang;                   /* 0x60 which way the light shines */
    short light_yang;                   /* 0x62 */
    short start_yang;                   /* 0x64 the line on which the fighters start */
    unsigned char textures[3];          /* 0x66 sets to load, 255: none */
    unsigned char fog_r;                /* 0x69 */
    unsigned char fog_g;                /* 0x6A */
    unsigned char fog_b;                /* 0x6B */
    unsigned char no_ground;            /* 0x6C 1: nothing around the ring */
    unsigned char sko_picture;          /* 0x6D 1: a picture after a super K.O. */
    unsigned char shadows;              /* 0x6E 1: the fighters cast shadows */
} Stage;                                /* 0x70 */

/* What lies around the ring, ground and buildings, cut into 6 by 6 squares (ground_layer_1,
   ground_layer_2). */
typedef struct {
    short *models;                      /* 0x0 -1 none */
    float size;                         /* 0x4 width of all six together */
    float margin;                       /* 0x8 up to how many times the width of the picture from its middle a
                                           corner counts as in view */
} Ground;                               /* 0xC */

/* Models of the ring (arena_floors, src/data/arena.c), -1 none. */
typedef struct {
    short floor;                        /* 0x0 */
    short post;                         /* 0x2 */
    short floor2;                       /* 0x4 */
} Floor;                                /* 0x6 */

/* A four-cornered piece of the ground (src/data/stage_obstacles.c), and the list of them for a stage. */
typedef struct {
    int no;                             /* 0x0 of what stands there */
    float v[8];                         /* 0x4 x and z of its corners */
} Area;                                 /* 0x24 */

typedef struct {
    Area *areas;                        /* 0x0 */
    int count;                          /* 0x4 */
} AreaList;                             /* 0x8 */

/* A searchlight far outside the ring. */
typedef struct {
    float x;                            /* 0x0 */
    float y;                            /* 0x4 */
    float z;                            /* 0x8 */
    unsigned short yang;                /* 0xC */
    unsigned short model;               /* 0xE */
} FarSearchlight;                       /* 0x10 */

#endif
