/* RODATA 0xB2230 */
/* The letters for entering a name

   There are two versions of that screen: D_B2230 has the letters as models that turn, D_B22B0
   as pictures, large for the letter that is being chosen and small for the ones before it. "<"
   goes back one letter, "@" ends the entry. */

typedef unsigned short Glyph;
typedef struct {
    short model;
    Glyph letter;
} Turning;
typedef struct {
    int large, small;              /* addresses of the pictures */
    Glyph letter;
} Letter;

/* The models of the letters that turn, in the order of D_B22B0. */
const Turning D_B2230[] = {
    {-1, ' '},
    {4632, 'A'},
    {4817, 'B'},
    {4818, 'C'},
    {4816, 'D'},
    {4629, 'E'},
    {4631, 'F'},
    {4630, 'G'},
    {4626, 'H'},
    {4625, 'I'},
    {4628, 'J'},
    {4627, 'K'},
    {4622, 'L'},
    {4621, 'M'},
    {4624, 'N'},
    {4623, 'O'},
    {4641, 'P'},
    {4640, 'Q'},
    {4643, 'R'},
    {4642, 'S'},
    {4637, 'T'},
    {4636, 'U'},
    {4639, 'V'},
    {4638, 'W'},
    {4634, 'X'},
    {4633, 'Y'},
    {4635, 'Z'},
    {4803, '.'},
    {4716, '?'},
    {4727, '!'},
    {4804, ' '},
    {4700, ' '},
};

/* The pictures of each letter, large and small, and its character. */
const Letter D_B22B0[] = {
    {0x19B7B8, 0x216620, 'A'},
    {0x19B97C, 0x2167E4, 'B'},
    {0x19BB40, 0x2169A8, 'C'},
    {0x19BD04, 0x216B6C, 'D'},
    {0x19BEC8, 0x216D30, 'E'},
    {0x19C414, 0x21727C, 'F'},
    {0x19C5D8, 0x217440, 'G'},
    {0x19C79C, 0x217604, 'H'},
    {0x19C960, 0x2177C8, 'I'},
    {0x19CB24, 0x21798C, 'J'},
    {0x19CCE8, 0x217B50, 'K'},
    {0x19CEAC, 0x217D14, 'L'},
    {0x19D234, 0x21809C, 'M'},
    {0x19D3F8, 0x218260, 'N'},
    {0x19D5BC, 0x218424, 'O'},
    {0x19D780, 0x2185E8, 'P'},
    {0x19DB08, 0x218970, 'Q'},
    {0x19DE90, 0x218CF8, 'R'},
    {0x19E054, 0x218EBC, 'S'},
    {0x19E484, 0x219244, 'T'},
    {0x19E648, 0x219408, 'U'},
    {0x19E80C, 0x2195CC, 'V'},
    {0x19E9D0, 0x219790, 'W'},
    {0x19EB94, 0x219954, 'X'},
    {0x19ED58, 0x219B18, 'Y'},
    {0x19EF1C, 0x219CDC, 'Z'},
    {0x19A610, 0x215478, '0'},
    {0x19A7D4, 0x21563C, '1'},
    {0x19A998, 0x215800, '2'},
    {0x19AB5C, 0x2159C4, '3'},
    {0x19AD20, 0x215B88, '4'},
    {0x19AEE4, 0x215D4C, '5'},
    {0x19B0A8, 0x215F10, '6'},
    {0x19B26C, 0x2160D4, '7'},
    {0x19B430, 0x216298, '8'},
    {0x19B5F4, 0x21645C, '9'},
    {0x19C250, 0x2170B8, '!'},
    {0x19DCCC, 0x218B34, '?'},
    {0x19D944, 0x2187AC, '.'},
    {0x19E2C0, 0x219080, ' '},
    {0x19C08C, 0x216EF4, '@'},
    {0x19D070, 0x217ED8, '<'},
};
