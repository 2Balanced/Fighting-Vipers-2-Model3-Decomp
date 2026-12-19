/* FUNC 0x39870 0x120 */
typedef struct Win {
    char pad0[0x2E];
    unsigned char b2E, b2F, b30;   /* 0x2E */
} Win;

extern Win *D_79F58[];
extern unsigned int D_11F020;
extern int F_3A0AC(void);

void F_39870(void)
{
    unsigned int n = F_3A0AC();
    unsigned int i, j;
    Win *o;

    for (j = 0; j < D_11F020; j++)
        D_79F58[j]->b30 = 0;
    for (i = 1; i <= n; i++) {
        for (j = 0; j < D_11F020; j++) {
            o = D_79F58[j];
            if (o->b30 == 0 && o->b2F == i) {
                if (i == 1) {
                    o->b2E = 2;
                    o->b2F = n;
                    o->b30 = 1;
                } else {
                    o->b2E = 1;
                    o->b2F = i - 1;
                    o->b30 = 1;
                }
                break;
            }
        }
    }
}
