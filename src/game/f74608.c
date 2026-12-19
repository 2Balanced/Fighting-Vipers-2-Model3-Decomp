/* FUNC 0x74608 0xC0 */
extern void F_3B498(void);
extern int F_3DD5C();
extern void F_20408(char *, short *, int, int, int, int);
extern short D_30EDCC[];
extern char D_B4298[], D_B42AC[], D_B42E0[];
extern int D_580C34;

void F_74608(void)
{
    char buf[256];

    F_3B498();
    F_20408(D_B4298, D_30EDCC, 0x17, 3, 0, 0);
    F_3DD5C(buf, D_B42AC, D_580C34);
    F_20408(buf, D_30EDCC, 0x18, 7, 0, 0);
    if (D_580C34 != 0)
        F_20408(D_B42E0, D_30EDCC, 8, 9, 0, 0);
}
