/* FUNC 0x39338 0x118 */
/* RODATA 0xA1170 */
typedef struct Win {
    char pad0[0x10];
    void (*p10)();                 /* 0x10 */
    char pad14[0x2E - 0x14];
    unsigned char b2E, b2F, b30;   /* 0x2E */
} Win;

extern Win *D_79F58[];
extern unsigned int D_11F020;
extern int D_27437C;
extern char *D_2742F0, *D_2742F4;
extern char D_30E0CC[];
extern int F_3DD5C(char *, const char *, ...);
extern int F_3A0AC(void);
extern void F_3A208(Win *), F_3A1B4(void *);

void F_39338(void)
{
    unsigned int n = D_11F020;
    unsigned int i, j, k;
    Win *o;

    if (D_27437C != 0) {
        F_3DD5C(D_30E0CC, "%s.%s", D_2742F0, D_2742F4);
        k = F_3A0AC();
        for (i = 1; i <= k; i++) {
            for (j = 0; j < n; j++) {
                o = D_79F58[j];
                if (o->b2F == i) {
                    if (o->b2E == 2)
                        F_3A208(o);
                    else
                        F_3A1B4(o);
                    if (o->p10 != 0)
                        o->p10(o);
                    break;
                }
            }
        }
    }
}
