/* FUNC 0x3B308 0x138 */
extern void F_2017C(void);
extern void F_2027C(char *, char *, int);
extern void F_5B800(void);
extern void F_5BA8C(void);

extern int D_274640, D_27463C, D_274634, D_274638;
extern char D_F10F8000[], D_30EDCC[], D_F10FC000[], D_3111CC[];
extern char D_F10F6000[], D_30E94C[], D_F10F6400[], D_30E14C[];
extern char D_F10F6800[], D_310DCC[], D_F10F6C00[], D_30E54C[];

void F_3B308(void)
{
    F_2017C();
    if (D_274640 == 0)
        F_2027C(D_F10F8000, D_30EDCC, 0x800);
    else {
        F_2027C(D_F10FC000, D_3111CC, 0x800);
        D_274640 = 0;
    }
    if (D_27463C & 1)
        F_2027C(D_F10F6000, D_30E94C, 0x100);
    if (D_27463C & 2)
        F_2027C(D_F10F6400, D_30E14C, 0x100);
    if (D_27463C & 4)
        F_2027C(D_F10F6800, D_310DCC, 0x100);
    if (D_27463C & 8)
        F_2027C(D_F10F6C00, D_30E54C, 0x100);
    if (D_274634 != 0)
        F_5B800();
    if (D_274638 != 0) {
        F_5BA8C();
        D_274638 = 0;
    }
}
