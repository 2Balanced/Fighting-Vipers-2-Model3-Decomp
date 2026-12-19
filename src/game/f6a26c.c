/* FUNC 0x6A26C 0xB0 */
typedef struct {
    unsigned char c[8];
} Name;

typedef struct {
    unsigned int score;            /* 0x0 */
    Name name;                     /* 0x4 */
} Entry;

extern Entry D_11F668[];
extern unsigned int D_580B68;
extern unsigned char D_580B40;

void F_6A26C(void)
{
    signed char i;

    i = 8;
    while (i >= 0) {
        if (D_11F668[i].score < D_580B68) {
            D_580B40 = i + 1;
            i = -1;
        } else {
            D_11F668[i + 1].score = D_11F668[i].score;
            D_11F668[i + 1].name.c[0] = D_11F668[i].name.c[0];
            D_11F668[i + 1].name.c[1] = D_11F668[i].name.c[1];
            D_11F668[i + 1].name.c[2] = D_11F668[i].name.c[2];
            D_11F668[i + 1].name.c[3] = D_11F668[i].name.c[3];
            D_11F668[i + 1].name.c[4] = D_11F668[i].name.c[4];
            D_11F668[i + 1].name.c[5] = D_11F668[i].name.c[5];
            D_11F668[i + 1].name.c[6] = D_11F668[i].name.c[6];
            D_11F668[i + 1].name.c[7] = D_11F668[i].name.c[7];
            i--;
            if (i < 0)
                D_580B40 = 0;
        }
    }
}
