/* FUNC 0x6A02C 0x240 */
typedef struct {
    short model;                   /* 0x0 */
    char pad2;
    unsigned char ch;              /* 0x3 */
} Letter;                          /* 0x4 */

typedef struct {
    int time;                      /* 0x0 */
    unsigned char name[4];         /* 0x4 */
} Best;                            /* 0x8 */

typedef struct {
    int score;                     /* 0x0 */
    unsigned char b4, who;         /* 0x4 */
    char pad6[2];
    unsigned char name[4];         /* 0x8 */
} Rank;                            /* 0xC */

extern signed char D_580B48, D_580B4C[];
extern unsigned char D_580B41, D_580B40;
extern const Letter D_B2230[];
extern int D_580B64, D_580B68, D_580B6C;
extern Best D_11F760[], D_11F6E0[];
extern Rank D_11F668[];

void F_6A02C(void)
{
    char buf[0x100];
    unsigned char i;

    if (D_580B64 & 8) {
        D_11F760[D_580B41].time = D_580B6C;
        for (i = 0; i < 4; i++) {
            if (i <= D_580B48)
                D_11F760[D_580B41].name[i] = D_B2230[D_580B4C[i]].ch;
            else
                D_11F760[D_580B41].name[i] = ' ';
        }
    } else {
        if (D_580B64 & 2) {
            D_11F668[D_580B40].score = D_580B68;
            D_11F668[D_580B40].who = D_580B41;
            for (i = 0; i < 4; i++) {
                if (i <= D_580B48)
                    D_11F668[D_580B40].name[i] = D_B2230[D_580B4C[i]].ch;
                else
                    D_11F668[D_580B40].name[i] = ' ';
            }
        }
        if (!(D_580B64 & 4))
            return;
        D_11F6E0[D_580B41].time = D_580B68;
        for (i = 0; i < 4; i++) {
            if (i <= D_580B48)
                D_11F6E0[D_580B41].name[i] = D_B2230[D_580B4C[i]].ch;
            else
                D_11F6E0[D_580B41].name[i] = ' ';
        }
    }
    D_580B40 = 0;
}
