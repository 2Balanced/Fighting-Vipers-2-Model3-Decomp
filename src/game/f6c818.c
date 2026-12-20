/* FUNC 0x6C818 0xE8 */
typedef struct {
    char pad0[0x28];
    unsigned int flags;            /* 0x28 */
} G;

extern G D_11F024;
extern void pmg_draw_model(int);

void F_6C818(short *list, int (*m)[7])
{
    int i, j, k;
    short *lp;

    k = 0;
    for (i = 0; i <= 5; i++) {
        lp = &list[k];
        for (j = 0; j <= 5; j++) {
            if ((D_11F024.flags & 0x800) || !(m[i][j] & m[i + 1][j] & m[i][j + 1] & m[i + 1][j + 1])) {
                if (*lp != -1)
                    pmg_draw_model(*lp);
            }
            k++;
            lp = &list[k];
        }
    }
}
