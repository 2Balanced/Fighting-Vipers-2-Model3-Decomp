/* RODATA 0xB41F0 */
/* DATA 0x2928DC */
/* Scenes of the attract mode

   Each scene of D_293754 shows one fighter with a motion of its own. With it come the objects
   that move (a helicopter with its rotors, or eight of them), more models, the light of each
   cut, the frames of the cuts, the pictures that slide in and the track of the camera. D_293260
   and D_293270 are the moving objects of the stages GREAT_BM and AC_CARRIER. */

typedef struct {
    char *name;
    int level, flag, nC;
    float x, y, z;
    float rx, ry, rz;
    float sx, sy, sz;
    int count;
    unsigned char *list;
} Joint;
typedef unsigned short Motion;     /* number of a motion, include/motions.inc */
typedef struct {
    int which;                     /* a bit for each of the eight objects, 1 the first */
    short *models[8];              /* the body, its two rotors, and one more or 0 */
    Joint *bones[8];
    float scale[8];
    Motion motion[8];
} Group;
typedef struct {
    float x, y, z;                 /* 0x0 */
    float s;                       /* 0xC */
    int w10;                       /* 0x10 */
    unsigned short h14;            /* 0x14 */
    unsigned short h16, h18, h1A;  /* 0x16 */
} Node;
typedef struct {
    short picture, x, y, step;
    short at, frames;              /* comes at this frame, for so many frames */
} Slide;
typedef struct {
    short turn_x, turn_y;
    float strength;
} Light;
typedef struct {
    int end;                       /* -1 ends the list */
    Node **models, **more;         /* drawn with the stage, and with the fighters */
    Group *group;
    Light *lights;                 /* one for each cut */
    short *cuts;                   /* the frames of the cuts, ended by 999 */
    Slide *slides;
    short nSlides, frames, fighter;
    unsigned char pad, next;       /* the fighter of the next scene */
    Motion motion;
    unsigned char pad2, stage;
    float ground, height;
    void *track;                   /* of the camera, src/asm/camera.s */
} Scene;

extern char D_111DC4[];
extern char D_111A94[];
extern char D_111BE8[];
extern char D_111CB4[];
extern char D_111B1C[];
extern char D_111AD8[];
extern char D_111B60[];
extern char D_111D80[];
extern char D_111C2C[];
extern char D_111A0C[];
extern char D_111C70[];
extern char D_111D3C[];
extern char D_111CF8[];
extern char D_111BA4[];
extern char D_111A50[];

/* The names of the demo's states, for the debug windows. */
char *D_2928DC[] = {"adv_demo_init", "adv_demo_wait", "adv_demo_main", "adv_demo_title", "adv_demo_exit"};

/* While switch 1 of the board is on, the models of a scene can be moved with the debug window:
   size, place and angles, and the strength of the light. */
float D_2928F0 = 1.0;

float D_2928F4 = 0;

float D_2928F8 = 0;

float D_2928FC = 0;

float D_292900 = 0.5;

unsigned short D_292904 = 0;

unsigned short D_292906 = 59072;

unsigned short D_292908 = 0;

/* How fast the two rotors of a helicopter turn. */
unsigned short D_29290A = 4096;

unsigned short D_29290C = 3072;

unsigned short D_29290E[] = {0, 0, 0};

unsigned char D_292914 = 0;

char D_292915 = 0;

/* Hidden: 1 when both players hold KICK while the attract mode starts. Then D_293494 is shown with
   EMI instead of D_293404: eight of these models instead of one. */
unsigned char D_292916 = 0;

unsigned short D_292918 = 180;

short D_29291A = 1300;

unsigned char D_29291C[] = {1, 2, 3, 0};

/* The helicopter: the body, its two rotors and the searchlight. */
Joint D_292920[] = {
    {"c_heri", 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 3, D_29291C},
    {"y_roter", 1, 0, 0, 0.3, 4.0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"z_roter", 1, 0, 0, -16.800001, 1.85, -0.8, 0, 0, 0, 1.0, 1.0, 1.0},
    {"c_serch", 1, 0, 0, 5.0, -3.3, 0, 0, 0, 0, 1.0, 1.0, 1.0},
};

/* The same at three tenths of the size. */
Joint D_292A10[] = {
    {"c_heri", 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 3, D_29291C},
    {"y_roter", 1, 0, 0, 0.09, 1.2, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"z_roter", 1, 0, 0, -5.04, 0.555, -0.24, 0, 0, 0, 1.0, 1.0, 1.0},
    {"c_serch", 1, 0, 0, 1.5, -0.99, 0, 0, 0, 0, 1.0, 1.0, 1.0},
};

/* What moves in the stage AC_CARRIER, with a fan where the helicopter has its rotor. */
Joint D_292B00[] = {
    {"c_heri", 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 3, D_29291C},
    {"fun", 1, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"non1", 1, 0, 0, 0.000001, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"non2", 1, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
};

/* Models: the helicopter with and without the searchlight, then what moves in the stage
   AC_CARRIER. */
short D_292BF0[] = {1814, 1839, 1835, 5188, 0, 1814, 1839, 1835, 0, 1714, 0, 0};

/* What moves in each scene, here in the one without a fighter. */
Group D_292C08 = {1, {D_292BF0}, {D_292920}, {1.0}, {2922 /* DEMO_HELI_B */}};

Group D_292C7C = {1, {D_292BF0}, {D_292A10}, {0.3}, {2920 /* DEMO_CHARY_HS */}};

Group D_292CF0 = {1, {D_292BF0}, {D_292920}, {1.0}, {2923 /* DEMO_JANE_H */}};

Group D_292D64 = {1, {D_292BF0}, {D_292920}, {1.0}, {2921 /* DEMO_GRACE_H */}};

Group D_292DD8 = {1, {D_292BF0}, {D_292A10}, {0.3}, {2924 /* DEMO_MAHLER_HS */}};

Group D_292E4C = {1, {D_292BF0}, {D_292920}, {1.0}, {2925 /* DEMO_PICKY_H */}};

Group D_292EC0 = {1, {D_292BF0}, {D_292920}, {1.0}, {2926 /* DEMO_RAX_H */}};

Group D_292F34 = {1, {D_292BF0}, {D_292920}, {1.0}, {2935 /* DEMO_TOKIO_H */}};

Group D_292FA8 = {7, {D_292BF0, D_292BF0, D_292BF0}, {D_292920, D_292920, D_292920},
    {1.0, 1.0, 1.0}, {2798 /* DEMO_HELI_A_01 */, 2799 /* DEMO_HELI_A_02 */, 2800 /* DEMO_HELI_A_03 */}};

Group D_29301C = {255, {D_292BF0, D_292BF0, D_292BF0, D_292BF0, D_292BF0, D_292BF0, D_292BF0, D_292BF0},
    {D_292920, D_292920, D_292920, D_292920, D_292920, D_292920, D_292920, D_292920},
    {1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0}, {2927 /* DEMO_TECH_H01 */, 2928 /* DEMO_TECH_H02 */,
    2929 /* DEMO_TECH_H03 */, 2930 /* DEMO_TECH_H04 */, 2931 /* DEMO_TECH_H05 */, 2932 /* DEMO_TECH_H06 */,
    2933 /* DEMO_TECH_H07 */, 2934 /* DEMO_TECH_H08 */}};

/* The stage GREAT_BM has one of these two. */
Group D_293090 = {1, {D_292BF0}, {D_292920}, {1.0}, {3000 /* HAN1_HEL */}};

Group D_293104 = {1, {D_292BF0}, {D_292920}, {1.0}, {3001 /* HAN2_HEL */}};

/* The stage AC_CARRIER has one of these two. */
Group D_293178 = {1, {D_292BF0 + 9}, {D_292B00}, {1.0}, {3003 /* ST_ACC_HAR_POSI2 */}};

Group D_2931EC = {1, {D_292BF0 + 9}, {D_292B00}, {1.0}, {3002 /* ST_ACC_HAR_POSI */}};

/* By the lowest bit of the frame's number when a set starts. */
Group *D_293260[] = {&D_293090, &D_293104, &D_293104, &D_293104};

/* The first when D_581456 is 2, otherwise the second. */
Group *D_293270[] = {&D_293178, &D_2931EC, &D_2931EC, &D_2931EC};

/* Models that belong to a scene: the place, the size, 1 for the colours of the player, the model
   and its angles. */
Node D_293280 = {-139.7, 93.0, -65.1, 1.0, 0, 1815, 59906, 21546, 23025};

Node D_29329C = {-2.0, 530.0, 1322.7, 1.7, 0, 5187};

Node D_2932B8 = {9.52, 172.4, 104.06, 1.0, 1, 1487, 0, 32768};

Node D_2932D4 = {8.52, 172.4, 104.06, 0.6, 1, 1487, 0, 34816};

Node D_2932F0 = {7.52, 172.4, 103.66, 0.4, 1, 1487, 4096, 8192};

Node D_29330C = {11.5, 172.4, 104.06, 0.4, 1, 1487};

Node D_293328 = {12.0, 172.4, 103.06, 0.6, 1, 1487, 16384, 17408, 16384};

Node D_293344 = {11.0, 172.4, 103.06, 1.0, 1, 1487, 0, 49152};

Node D_293360 = {11.52, 172.4, 103.06, 1.0, 1, 1487, 0, 59392};

Node D_29337C = {8.52, 172.4, 102.06, 4.0, 1, 1487, 0, 32768};

/* No models. */
Node *D_293398[9] = {0};

/* Behind SANMAN. */
Node *D_2933BC[9] = {&D_293280};

/* Behind HONEY. */
Node *D_2933E0[9] = {&D_29329C};

/* Beside EMI. */
Node *D_293404[9] = {&D_2932B8};

Node *D_293428[] = {&D_2932B8, &D_2932D4};

Node *D_293430[] = {&D_2932B8, &D_2932D4, &D_2932F0};

Node *D_29343C[] = {&D_2932B8, &D_2932D4, &D_2932F0, &D_29330C};

Node *D_29344C[] = {&D_2932B8, &D_2932D4, &D_2932F0, &D_29330C, &D_293328};

Node *D_293460[] = {&D_2932B8, &D_2932D4, &D_2932F0, &D_29330C, &D_293328, &D_293344};

Node *D_293478[] = {&D_2932B8, &D_2932D4, &D_2932F0, &D_29330C, &D_293328, &D_293344, &D_293360};

/* All eight, for D_292916. */
Node *D_293494[] = {
    &D_2932B8, &D_2932D4, &D_2932F0, &D_29330C, &D_293328, &D_293344, &D_293360, &D_29337C, 0,
};

/* One more of them each time; nothing uses these lists. */
Node **D_2934B8[] = {D_293404, D_293428, D_293430, D_29343C, D_29344C, D_293460, D_293478, D_293494};

/* Nothing slides in. */
Slide D_2934D8 = {15};

/* The name of the fighter slides in from the right or from the left. */
Slide D_2934E4 = {3, 62, 3, -4, 102, 100};

Slide D_2934F0 = {10, -28, 35, 4, 102, 100};

Slide D_2934FC = {5, 62, 3, -4, 102, 100};

Slide D_293508 = {7, -28, 35, 4, 102, 100};

Slide D_293514 = {0, 62, 35, -4, 102, 100};

Slide D_293520 = {11, 62, 3, -4, 102, 100};

Slide D_29352C = {1, -28, 3, 4, 307, 100};

Slide D_293538 = {8, -28, 35, 4, 102, 100};

Slide D_293544 = {4, 62, 35, -4, 102, 100};

Slide D_293550 = {2, 62, 3, -4, 307, 100};

Slide D_29355C = {6, -28, 35, 4, 307, 100};

/* Four texts one after the other. */
Slide D_293568[] = {
    {22, 0, 0, 0, 0, 140},
    {23, 0, 0, 0, 154, 140},
    {24, 0, 0, 0, 307, 140},
    {25, 0, 0, 0, 460, 140},
};

Slide D_293598[] = {
    {26, 0, 0, 0, 0, 140},
    {27, 0, 0, 0, 154, 140},
    {28, 0, 0, 0, 307, 140},
    {29, 0, 0, 0, 460, 140},
};

/* No light of its own. */
Light D_2935C8 = {0};

/* The light of each cut: its direction as two angles, and its strength. */
Light D_2935D0[] = {
    {28672, -16384, 0.1},
    {-4096, -16384, 0.25},
    {-8192, -12288, 0.8},
};

Light D_2935E8[] = {
    {-20480, 0, 0.15},
    {20480, 0, 0.6},
    {-20480, 12288, 0.2},
};

Light D_293600[] = {
    {-12288, 8192, 0.2},
    {4096, 24576, 0.8},
    {0, 24576, 0.35},
};

Light D_293618[] = {
    {-20480, -24576, 0.35},
    {-12288, 8192, 0.2},
    {1024, 4096, 0.15},
};

Light D_293630[] = {
    {-4096, 28672, 0.45},
    {-22528, 20480, 0.45},
    {-8192, 20480, 0.8},
};

Light D_293648[] = {
    {-4096, 20480, 0.45},
    {-4096, 14336, 0.4},
};

Light D_293658[] = {
    {10240, 16384, 0.15},
    {0, 26624, 0.15},
    {0, -6144, 0.15},
    {28672, -32768, 0.15},
    {-24576, -16384, 0.15},
    {6144, -20480, 0.15},
    {-10240, 20480, 0.15},
    {22528, -24576, 0.15},
    {-32768, -26624, 0.15},
};

Light D_2936A0[] = {
    {-30720, -16384, 0.4},
    {-6144, -26624, 0.5},
};

Light D_2936B0[] = {
    {-4096, -28672, 0.35},
    {28672, -20480, 0.4},
    {-20480, 18432, 0.4},
};

Light D_2936C8 = {0, -12288, 0.25};

Light D_2936D0[] = {
    {-20480, -28672, 0.4},
    {-30720, 22784, 0.4},
    {-24576, 28672, 0.7},
};

Light D_2936E8[] = {
    {-26624, 16384, 0.25},
    {-26624, 16384, 0.5},
    {-24576, -12288},
};

Light D_293700 = {-12288, -12288, 0.25};

/* The frames of the cuts, a list for each scene, ended by 999. */
short D_293708 = 999;

short D_29370A[] = {39, 78, 999};

short D_293710[] = {39, 78, 999};

short D_293716[] = {58, 131, 999};

short D_29371C[] = {78, 142, 999};

short D_293722[] = {102, 174, 999};

short D_293728[] = {102, 999};

short D_29372C[] = {6, 12, 18, 24, 51, 57, 63, 77, 999};

short D_29373E[] = {205, 999};

short D_293742[] = {110, 341, 999};

short D_293748[] = {81, 158, 999};

short D_29374E[] = {102, 307, 999};

/* The scenes, in the order they are shown. */
Scene D_293754[] = {
    {0, D_293398, D_293398, &D_292F34, D_2935D0, D_29370A, &D_2934E4, 1, 204, 3, 0, 10, 2594 /* DEMO_TOKIO */,
        0, 21, 999.99, 0, D_111DC4},
    {0, D_293398, D_293398, &D_292C7C, D_2935E8, D_293710, &D_2934F0, 1, 204, 10, 0, 5, 2825 /* DEMO_CHARY */,
        0, 23, 999.99, 0, D_111A94},
    {0, D_293398, D_293398, &D_292CF0, D_293600, D_29371C, &D_2934FC, 1, 204, 5, 0, 7, 2827 /* DEMO_JANE */, 0,
        21, 999.99, -4.1, D_111BE8},
    {0, D_293398, D_293398, &D_292E4C, D_293618, D_293716, &D_293508, 1, 204, 7, 0, 0, 2902 /* DEMO_PICKY_EP */,
        0, 21, -0.8, 0, D_111CB4},
    {0, D_293398, D_293398, &D_292FA8, &D_2935C8, &D_293708, D_293568, 4, 613, 15, 0, 15, 0, 0, 21, 999.99, 0, D_111B1C},
    {0, D_293398, D_293398, &D_292D64, D_293630, D_293722, &D_293514, 1, 204, 0, 0, 11, 2826 /* DEMO_GRACE */,
        0, 21, -0.02, 0, D_111AD8},
    {0, D_293398, D_293398, &D_292C08, &D_2935C8, &D_293708, D_293598, 4, 613, 15, 0, 15, 0, 0, 21, 999.99, 0, D_111B60},
    {0, D_293398, D_293404, &D_29301C, D_293648, D_293728, &D_293520, 1, 204, 11, 0, 13, 2831 /* DEMO_TECHNO */,
        0, 21, 999.99, -3.72, D_111D80},
    {0, D_293398, D_293398, 0, D_293658, D_29372C, &D_2934D8, 0, 102, 13, 0, 1, 2592 /* DEMO_KARN */, 0, 19,
        999.99, 0, D_111C2C},
    {0, D_293398, D_293398, 0, D_2936A0, D_29373E, &D_29352C, 1, 409, 1, 0, 8, 2589 /* DEMO_BAHN */, 0, 20,
        -0.01, 0, D_111A0C},
    {0, D_293398, D_293398, &D_292DD8, D_2936B0, D_293748, &D_293538, 1, 204, 8, 0, 4, 2828 /* DEMO_MAHLER */,
        0, 23, 999.99, 0, D_111C70},
    {0, D_2933BC, D_293398, 0, &D_2936C8, &D_293708, &D_293544, 1, 204, 4, 0, 2, 2830 /* DEMO_SANMAN */, 0, 23,
        999.99, 0, D_111D3C},
    {0, D_293398, D_293398, &D_292EC0, D_2936D0, D_293742, &D_293550, 1, 409, 2, 0, 6, 2829 /* DEMO_RAX */, 0,
        21, -192.34, 0, D_111CF8},
    {0, D_2933E0, D_293398, 0, D_2936E8, D_29374E, &D_29355C, 1, 409, 6, 0, 9, 2979 /* DEMO_HONEY_EP */, 0, 21,
        999.99, -4.1, D_111BA4},
    {0, D_293398, D_293398, 0, &D_293700, &D_293708, &D_2934D8, 0, 102, 9, 0, 15, 2590 /* DEMO_BM */, 0, 25,
        999.99, 0, D_111A50},
    {-1, 0, 0, 0, 0, 0, 0, 0, 0, 15, 0, 15},
};

unsigned int D_293A94[] = {0x10000000, 0x1C000000};

unsigned char D_293A9C = 0;
