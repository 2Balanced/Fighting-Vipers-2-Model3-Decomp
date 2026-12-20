/* RODATA 0xB33B8 */
/* DATA 0x2927E0 */
/* Lines of the book-keeping pages

   Five pages: everything together, the games against the computer by their length and then by
   stage, the games against each other by their length, and the fighters. Places are in
   characters, column first. D_2927E4, the names of the fighters, also serves the diagram of
   wins (F_70924). In D_29284C the stages of 3-B and 4-B have changed places: in course.c they
   are 11 and 10. */

typedef struct {
    signed char x, y;
    char *s;
} Msg;
typedef struct {
    signed char x, y;
    char *s;
} Line;
typedef struct {
    unsigned char no;
    char *name;
} Name;
typedef struct {
    char *name;
    unsigned char no;
} Round;

char D_2927E0[4] = "\034";

/* The fighters in the order of the page. */
Name D_2927E4[] = {
    {0, "  GRACE"},
    {1, "   BAHN"},
    {2, "  RAXEL"},
    {3, "  TOKIO"},
    {4, " SANMAN"},
    {5, "   JANE"},
    {6, "  HONEY"},
    {7, "  PICKY"},
    {8, " MAHLER"},
    {10, "CHARLIE"},
    {11, "    EMI"},
    {13, "   KUHN"},
    {14, " DELSOL"},
};

/* The titles of the five pages. */
const Msg D_B3420[] = {
    {23, 4, "GLOBAL DATA   "},
    {23, 4, "1P PLAY DATA 1"},
    {23, 4, "1P PLAY DATA 2"},
    {23, 4, "VS GAME DATA  "},
    {23, 4, "CHARACTER DATA"},
};

/* GLOBAL DATA: place and text of its lines. */
const Line D_B3498[] = {
    {15, 8, " COIN CHUTE #1"},
    {15, 9, " COIN CHUTE #2"},
    {15, 10, "TOTAL COINS"},
    {15, 12, "   COIN CREDITS"},
    {15, 13, "SERVICE CREDITS"},
    {15, 14, "  TOTAL CREDITS"},
    {15, 16, "  1P PLAY TIME"},
    {15, 17, "  VS PLAY TIME"},
    {15, 18, "PLAY WAIT TIME"},
    {15, 19, "     PLAY TIME"},
    {15, 20, "    OTHER TIME"},
    {15, 21, "    TOTAL TIME"},
    {15, 23, "PLAY TIME RATIO"},
    {15, 25, "      1P GAME COUNT"},
    {15, 26, "CONTINUE GAME COUNT"},
    {15, 27, "      VS GAME COUNT"},
    {15, 28, "   TOTAL GAME COUNT"},
    {15, 30, "   1P TIME AVERAGE"},
    {15, 31, "   VS TIME AVERAGE"},
    {15, 32, "TOTAL TIME AVERAGE"},
};

/* 1P PLAY DATA 1: place and text of its lines. */
const Line D_B3690[] = {
    {15, 8, "1P GAME     COUNT"},
    {15, 9, "1P CLEAR    COUNT"},
    {15, 11, "1P PLAY TIME"},
    {15, 12, "1P PLAY TIME AVERAGE"},
    {5, 15, "    TIME    COUNT   CLEAR"},
    {34, 15, "    TIME    COUNT   CLEAR"},
    {5, 17, "0 ~ 0'30\""},
    {34, 17, "  ~ 1'00\""},
    {5, 18, "  ~ 1'30\""},
    {34, 18, "  ~ 2'00\""},
    {5, 19, "  ~ 2'30\""},
    {34, 19, "  ~ 3'00\""},
    {5, 20, "  ~ 3'30\""},
    {34, 20, "  ~ 4'00\""},
    {5, 21, "  ~ 4'30\""},
    {34, 21, "  ~ 5'00\""},
    {5, 22, "  ~ 5'30\""},
    {34, 22, "  ~ 6'00\""},
    {5, 23, "  ~ 6'30\""},
    {34, 23, "  ~ 7'00\""},
    {5, 24, "  ~ 7'30\""},
    {34, 24, "  ~ 8'00\""},
    {5, 25, "  ~ 8'30\""},
    {34, 25, "  ~ 9'00\""},
    {5, 26, "  ~ 9'30\""},
    {34, 26, "  ~10'00\""},
    {5, 27, "  ~10'30\""},
    {34, 27, "  ~11'00\""},
    {5, 28, "  ~11'30\""},
    {34, 28, "  ~12'00\""},
    {5, 29, "  ~12'30\""},
    {34, 29, "  ~13'00\""},
    {5, 30, "  ~13'30\""},
    {34, 30, "  ~14'00\""},
    {5, 31, "  ~14'30\""},
    {34, 31, "  ~15'00\""},
    {5, 32, "  ~15'30\""},
    {34, 32, "  ~ MAX"},
};

/* 1P PLAY DATA 2: place and text of its lines. The last one is the heading of the list of stages. */
const Line D_B39A8[] = {
    {15, 8, "1P GAME     COUNT"},
    {15, 9, "1P CONTINUE COUNT"},
    {15, 11, "1P PLAY TIME"},
    {15, 12, "1P PLAY TIME AVERAGE"},
    {15, 15, "STAGE |  COUNT  CONTINUE"},
};

/* VS GAME DATA: place and text of its lines. */
const Line D_B3A00[] = {
    {15, 8, "VS SET COUNT"},
    {15, 10, "VS SET TIME TOTAL"},
    {15, 11, "VS SET TIME AVERAGE"},
    {11, 15, "    TIME    COUNT"},
    {34, 15, "    TIME    COUNT"},
    {11, 17, "0 ~ 0'02\""},
    {34, 17, "  ~ 0'04\""},
    {11, 18, "  ~ 0'06\""},
    {34, 18, "  ~ 0'08\""},
    {11, 19, "  ~ 0'10\""},
    {34, 19, "  ~ 0'12\""},
    {11, 20, "  ~ 0'14\""},
    {34, 20, "  ~ 0'16\""},
    {11, 21, "  ~ 0'18\""},
    {34, 21, "  ~ 0'20\""},
    {11, 22, "  ~ 0'22\""},
    {34, 22, "  ~ 0'24\""},
    {11, 23, "  ~ 0'26\""},
    {34, 23, "  ~ 0'28\""},
    {11, 24, "  ~ 0'30\""},
    {34, 24, "  ~ 0'32\""},
    {11, 25, "  ~ 0'34\""},
    {34, 25, "  ~ 0'36\""},
    {11, 26, "  ~ 0'38\""},
    {34, 26, "  ~ 0'40\""},
    {11, 27, "  ~ 0'42\""},
    {34, 27, "  ~ 0'44\""},
    {11, 28, "  ~ 0'46\""},
    {34, 28, "  ~ 0'48\""},
    {11, 29, "  ~ 0'50\""},
    {34, 29, "  ~ 0'52\""},
    {11, 30, "  ~ 0'54\""},
    {34, 30, "  ~ 0'56\""},
    {11, 31, "  ~ 0'58\""},
    {34, 31, "  ~ 0'60\""},
    {11, 32, "  ~ 0'62\""},
    {34, 32, "  ~ MAX"},
};

/* CHARACTER DATA: place and text of its lines. */
const Line D_B3CE8[] = {
    {19, 8, ""},
    {10, 11, "               1P PLAY        VS PLAY"},
};

/* The stages in the order of the page, and the place of each in the book-keeping record. */
Round D_29284C[] = {
    {"1    ", 9},
    {"2    ", 1},
    {"3-A  ", 7},
    {"3-B  ", 10},
    {"4-A  ", 2},
    {"4-B  ", 11},
    {"5    ", 6},
    {"6-A  ", 12},
    {"6-B  ", 5},
    {"7-A  ", 8},
    {"7-B  ", 3},
    {"BONUS", 31},
    {"FINAL", 4},
};

char D_2928B4[4] = "\034";
