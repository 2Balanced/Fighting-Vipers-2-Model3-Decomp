/* FUNC 0x392C0 0x78 */
/* DATA 0x2743A8 */
extern void read_pads(void);
extern void F_3F6F4(void);
extern void F_39450(void);
extern void F_394A8(void);
extern void F_394FC(char *);
extern int F_3A100(void);
extern int F_3A0AC(void);
extern int F_3A14C(void);
extern int D_274378;
extern char D_3179CC[], D_3179DC[];

int D_2743A8 = 0;
int D_2743AC = 0;
int D_2743B0 = -1;

void F_392C0(void)
{
    read_pads();
    F_3F6F4();
    F_39450();
    if (D_274378 != 0) {
        F_394A8();
        F_394FC(D_3179CC);
        F_394FC(D_3179DC);
        D_2743AC = F_3A100();
        D_2743A8 = F_3A0AC();
        D_2743B0 = F_3A14C();
    }
}
