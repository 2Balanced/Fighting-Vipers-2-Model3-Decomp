/* FUNC 0x6A974 0x224 */
typedef struct {
    int model[2];                  /* 0x0 */
    char pad8;
    unsigned char ch;              /* 0x9 */
    char padA[2];
} Letter;                          /* 0xC */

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
extern unsigned char D_580B44[4], D_580B42, D_580B41, D_580B40;
extern const Letter D_B22B0[];
extern int D_580B64, D_580B68, D_580B6C;
extern Best D_11F760[], D_11F6E0[];
extern Rank D_11F668[];
extern int F_6AB98(void);

void F_6A974(void)
{
    char buf[0x100];
    unsigned char i;

    for (i = 0; i < 3; i++) {
        if (i <= D_580B48)
            D_580B44[i] = D_B22B0[D_580B4C[i]].ch;
        else
            D_580B44[i] = ' ';
    }
    D_580B44[3] = ' ';
    D_580B42 = F_6AB98();
    if (D_580B42 != 0) {
        D_580B44[0] = 'F';
        D_580B44[1] = 'V';
        D_580B44[2] = '2';
        D_580B44[3] = ' ';
    }
    if (D_580B64 & 8) {
        D_11F760[D_580B41].time = D_580B6C;
        for (i = 0; i < 3; i++)
            D_11F760[D_580B41].name[i] = D_580B44[i];
    } else {
        if (D_580B64 & 2) {
            D_11F668[D_580B40].score = D_580B68;
            D_11F668[D_580B40].who = D_580B41;
            for (i = 0; i < 3; i++)
                D_11F668[D_580B40].name[i] = D_580B44[i];
        }
        if (D_580B64 & 4) {
            D_11F6E0[D_580B41].time = D_580B68;
            for (i = 0; i < 3; i++)
                D_11F6E0[D_580B41].name[i] = D_580B44[i];
        }
    }
}
