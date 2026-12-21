/* What the records of all tasks (src/data/tasks.s) begin with. The record of the running task is in r12
   while its routine runs; a task goes on to its next step by putting another routine in its record.
   The tasks with fields of their own: player.h, camera.h, coli.h, cpu.h and the ones below. */
#ifndef TASK_H
#define TASK_H

typedef struct {
    int flag;                           /* 0x0 1 the task runs */
    void (*routine)(void);              /* 0x4 called every frame */
    signed char no;                     /* 0x8 0 or 1 for the tasks there are two of */
    char pad9[0x28 - 0x9];
    int stack;                          /* 0x28 the stack pointer and the top of the matrix stack when the routine
                                           was called */
    int matrix_stack;                   /* 0x2C */
    unsigned int time;                  /* 0x30 microseconds the routine took, in the last frame */
    unsigned int longest;               /* 0x34 */
    unsigned int average;               /* 0x38 */
    unsigned int total;                 /* 0x3C */
    unsigned int runs;                  /* 0x40 */
} Task;                                 /* 0x44 */

/* The tasks "entry1" (0x700000, entry1_ptr) and "entry2" (0x700100, entry2_ptr): the choice of a
   fighter. */
typedef struct {
    int flag;                           /* 0x0 1 the task runs, 2 a person plays, 8 done, 0x20 chosen */
    void (*routine)(void);              /* 0x4 */
    signed char no;                     /* 0x8 */
    char pad9[0x55 - 0x9];
    unsigned char buttons;              /* 0x55 just pressed: 1 punch, 2 kick, 4 guard, 8 escape */
    char pad56[0x100 - 0x56];
} Entry;                                /* 0x100 */

/* The tasks "replay" (0x70E600, replay_ptr) and "record" (record_ptr), src/asm/replay.s. Frames are
   counted in a ring of 320. */
typedef struct {
    int flag;                           /* 0x0 */
    void (*routine)(void);              /* 0x4 */
    signed char no;                     /* 0x8 */
    char pad9[0x44 - 0x9];
    int frame;                          /* 0x44 the one that comes next */
    int first;                          /* 0x48 */
    int last;                           /* 0x4C */
    int short_first;                    /* 0x50 of the replay in the middle of a fight */
    int short_last;                     /* 0x54 */
    int short_frame;                    /* 0x58 */
    int stop;                           /* 0x5C */
    char pad60[0x100 - 0x60];
} Replay;                               /* 0x100 */

/* A task as it stands in the list of tasks (task_setups). */
typedef struct {
    int flag;                           /* 0x0 1 runs from the start */
    void (*routine)(void);              /* 0x4 */
    int no;                             /* 0x8 */
    Task *work;                         /* 0xC its record */
    int size;                           /* 0x10 */
    char *name;                         /* 0x14 */
} TaskSetup;                            /* 0x18 */

/* A value for each of the two players. */
typedef struct BytePair {
    unsigned char p1;                   /* 0x0 */
    unsigned char p2;                   /* 0x1 */
} BytePair;                             /* 0x2 */

typedef struct IntPair {
    int p1;                             /* 0x0 */
    int p2;                             /* 0x4 */
} IntPair;                              /* 0x8 */

#endif
