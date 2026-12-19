/* FUNC 0x3A100 0x4C */
typedef struct {
    char pad[0x2E];
    unsigned char active;   /* 0x2E */
} Obj;

extern int D_11F020;
extern Obj *D_79F58[];

int F_3A100(void)
{
    int i;

    for (i = 0; i < D_11F020; i++)
        if (D_79F58[i]->active == 2)
            return i;
    return -1;
}
