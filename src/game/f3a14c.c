/* FUNC 0x3A14C 0x68 */
typedef struct {
    char pad[0x2F];
    unsigned char level;   /* 0x2F */
} Obj;

extern int D_11F020;
extern Obj *D_79F58[];

int F_3A14C(void)
{
    int i;
    int best = 0;
    int idx = 0;

    for (i = 0; i < D_11F020; i++)
        if (best < D_79F58[i]->level) {
            best = D_79F58[i]->level;
            idx = i;
        }
    return best ? idx : -1;
}
