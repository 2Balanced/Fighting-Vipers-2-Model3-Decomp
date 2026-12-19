/* FUNC 0x3A0AC 0x54 */
typedef struct {
    char pad[0x2E];
    unsigned char active;   /* 0x2E */
} Obj;

extern unsigned int D_11F020;
extern Obj *D_79F58[];

int F_3A0AC(void)
{
    unsigned int i;
    int n = 0;

    for (i = 0; i < D_11F020; i++)
        if (D_79F58[i]->active)
            n++;
    return n;
}
