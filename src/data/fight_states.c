/* RODATA 0xA17D0 */
/* DATA 0x27499C */
/* Things that happen to a fighter

   What a hit, a throw or a wall does to a fighter takes some time and has a number from 0 to
   51. Each number has a routine that starts it (F_48604) and most have one for every frame
   after that (F_48FF4). */

typedef struct {
    void (*start)(void), (*frame)(void);
} Event;
typedef unsigned short Motion;     /* number of a motion, include/motions.inc */
typedef struct {
    float speed;
    short frame;
    Motion motion;
} WallJump;

extern void F_4865C();
extern void F_49050();
extern void F_48870();
extern void F_491F0();
extern void F_48814();
extern void F_49364();
extern void F_49428();
extern void F_494EC();
extern void F_495B0();
extern void F_4967C();
extern void F_489A4();
extern void F_4A240();
extern void F_4889C();
extern void F_49748();
extern void F_49934();
extern void F_4B3C0();
extern void F_48D1C();
extern void F_4BC90();
extern void F_4CB08();
extern void F_4CB2C();
extern void F_49CD4();
extern void F_488E4();
extern void F_499E8();
extern void F_486A0();
extern void F_4A084();
extern void F_486FC();
extern void F_4A1A4();
extern void F_487AC();
extern void F_48760();
extern void F_4CD90();
extern void F_48DE4();
extern void F_4D860();
extern void F_4CB98();
extern void F_487E4();
extern void F_4A1C0();
extern void F_48D54();
extern void F_4D1AC();
extern void F_489A0();
extern void F_4894C();
extern void F_4B650();
extern void F_4CCDC();
extern void F_48D90();
extern void F_4D054();
extern void F_4CF18();
extern void F_48E18();
extern void F_4CF64();
extern void F_4CD00();
extern void F_4CECC();
extern void F_4CD24();
extern void F_4CD48();
extern void F_4CD6C();
extern void F_4D140();
extern void F_4CB50();
extern void F_4CB74();
extern void F_48E70();
extern void F_4D8F8();
extern void F_4D240();
extern void F_4D56C();
extern void F_4D590();
extern void F_4D750();
extern void F_497F4();
extern void F_49894();
extern void F_48EB4();
extern void F_4D958();
extern void F_49EAC();

/* For each number the routine that starts it and the one that runs every frame. */
const Event D_A17D0[] = {
    {F_4865C, F_49050},
    {F_48870, F_491F0},
    {F_48814, F_49364},
    {F_48814, F_49428},
    {F_48814, F_494EC},
    {F_48814, F_495B0},
    {F_48814, F_4967C},
    {F_489A4, F_4A240},
    {F_4889C, F_49748},
    {F_4889C, F_49934},
    {F_4865C, F_4B3C0},
    {F_48D1C, F_4BC90},
    {F_4865C, F_4CB08},
    {F_4865C, F_4CB2C},
    {F_4865C, F_49CD4},
    {F_488E4, F_499E8},
    {F_486A0, F_4A084},
    {F_486FC, F_4A1A4},
    {F_487AC, F_4A1A4},
    {F_48760, F_4A1A4},
    {F_4865C, F_4CD90},
    {F_48DE4, F_4D860},
    {F_4865C, F_4CB98},
    {F_4865C},
    {F_487E4, F_4A1C0},
    {F_48D54},
    {F_4865C, F_4D1AC},
    {F_4865C},
    {F_489A0},
    {F_4894C, F_4B650},
    {F_4865C, F_4CCDC},
    {F_48D90, F_4D054},
    {F_48DE4, F_4CF18},
    {F_48E18, F_4CF64},
    {F_4865C, F_4CD00},
    {F_48DE4, F_4CECC},
    {F_4865C},
    {F_4865C, F_4CD24},
    {F_4865C, F_4CD48},
    {F_4865C, F_4CD6C},
    {F_4865C, F_4D140},
    {F_4865C, F_4CB50},
    {F_4865C, F_4CB74},
    {F_48E70, F_4D8F8},
    {F_4865C, F_4D240},
    {F_4865C, F_4D56C},
    {F_4865C, F_4D590},
    {F_4865C, F_4D750},
    {F_4889C, F_497F4},
    {F_4889C, F_49894},
    {F_48EB4, F_4D958},
    {F_4865C, F_49EAC},
};

/* How a fighter comes off a wall, by kind: the share of the speed that is left, how many frames
   longer it stays in the air (-1: it drops at once), and a motion that nothing reads. */
const WallJump D_A1970[] = {
    {1.0, 0, 1226 /* TA_JUMP_SAN */},
    {1.3, 0, 1226 /* TA_JUMP_SAN */},
    {0.2, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, 10, 1226 /* TA_JUMP_SAN */},
    {1.3, 10, 1226 /* TA_JUMP_SAN */},
    {0.2, 10, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, -1, 1226 /* TA_JUMP_SAN */},
    {1.3, -1, 1226 /* TA_JUMP_SAN */},
    {0.2, -1, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
};

/* Not used: the direction a fighter would get, by the upper four bits of an angle. */
const unsigned short D_A19F0[] = {
    0, 0, 32768, 32768, 49152, 49152, 49152, 49152, 16384, 16384, 16384, 16384, 16384, 16384,
    16384, 16384,
};

/* Not used: like D_A14C4 (turns.c) with other limits. */
const unsigned char D_A1A10[] = {0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 0};

/* Not used: the four directions as angles. */
const unsigned short D_A1A20[] = {0, 16384, 32768, 49152};

/* The walls a fighter has in front, by the upper four bits of its direction: 1, 2, 4 and 8 are
   walls 0 to 3. */
const unsigned char D_A1A28[] = {4, 4, 12, 8, 8, 8, 9, 1, 1, 1, 3, 2, 2, 2, 6, 4};

/* The walls a fighter is near to, by their four bits, for the debug windows. */
char *D_27499C[] = {
    "--------", "WALL  0 ", "WALL 1 ", "WALL 0+1 ", "WALL  2 ", "ERR  0+2", "WALL 1+2",
    "ERR 0+1+2", "WALL  3 ", "WALL 3+0", "ERR  1+3", "ERR 0+1+3", "ERR  2+3", "ERR0+2+3",
    "ERR1+2+3", "ERR0+1+2+3",
};
