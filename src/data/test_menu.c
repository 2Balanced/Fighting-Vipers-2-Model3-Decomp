/* RODATA 0xB2960 */
/* Lines of the test mode

   The menu with the state each line leads to, the input test and the menu of the output test.
   Places are in characters, column first. */

typedef struct {
    signed char x, y;
    char *s;
    short next;
} Item;
typedef struct {
    signed char a, b;
    char *c;
} Rec;
typedef struct {
    signed char x, y;
    unsigned int mask;
} Item2;
typedef struct {
    signed char x, y;
    char *s;
} Line;

/* The menu of the test mode: place and text of its lines, and the state each one leads to. */
const Item D_B2960[] = {
    {22, 37, "EXIT", -1},
    {22, 6, "CPU MEMORY TEST", 2},
    {22, 8, "VIDEO MEMORY TEST", 4},
    {22, 10, "BOUNDARY SCAN TEST", 6},
    {22, 12, "INPUT TEST", 8},
    {22, 14, "OUTPUT TEST", 10},
    {22, 16, "SOUND TEST", 12},
    {22, 18, "C.R.T. TEST", 14},
    {22, 20, "GAME ASSIGNMENTS", 18},
    {22, 22, "COIN ASSIGNMENTS", 20},
    {22, 24, "BOOKKEEPING", 22},
    {22, 26, "VS DIAGRAM", 24},
    {22, 28, "BACKUP DATA CLEAR", 26},
    {22, 30, "ALL INITIALIZE", 28},
};

/* The input test: place and text of its lines. */
const Rec D_B2ADC[] = {
    {26, 3, "INPUT TEST"},
    {19, 8, "PLAYER       1P      2P"},
    {19, 11, "PUNCH"},
    {19, 13, "KICK"},
    {19, 15, "GUARD"},
    {19, 18, "UP"},
    {19, 20, "DOWN"},
    {19, 22, "LEFT"},
    {19, 24, "RIGHT"},
    {19, 27, "START"},
    {19, 30, "COIN CHUTE #1"},
    {19, 32, "COIN CHUTE #2"},
    {19, 34, "SERVICE"},
    {19, 36, "TEST"},
    {14, 45, "PRESS SERVICE+TEST BUTTON TO EXIT"},
};

/* The input test: where ON or OFF stands for each of the 20 inputs, and its bit. */
const Item2 D_B2BFC[] = {
    {32, 11, 256},
    {40, 11, 65536},
    {32, 13, 512},
    {40, 13, 0x20000},
    {32, 15, 1024},
    {40, 15, 0x40000},
    {32, 18, 8192},
    {40, 18, 0x200000},
    {32, 20, 4096},
    {40, 20, 0x100000},
    {32, 22, 32768},
    {40, 22, 0x800000},
    {32, 24, 16384},
    {40, 24, 0x400000},
    {32, 27, 16},
    {40, 27, 32},
    {36, 30, 1},
    {36, 32, 2},
    {36, 34, 0x40000008},
    {36, 36, 0x80000004},
};

/* The output test: place and text of its lines. */
const Line D_B2C9C[] = {
    {25, 24, "EXIT"},
    {25, 16, "1P SIDE CHECK"},
    {25, 18, "2P SIDE CHECK"},
    {25, 20, "CLEAR CHECK"},
};
