/* FUNC 0x326AC 0xD0 */
/* RODATA 0x92D34 */
extern int D_300000[81], D_300144[81], D_300288[81];
extern int D_798000;
extern int *D_580C38;
extern unsigned char D_580C18;
extern short D_30EDCC[];
extern void F_33590(void);
extern void F_341EC(void);
extern void F_32448(void);
extern void F_32208(void);
extern void F_348E8(void);
extern void draw_text(char *, short *, int, int, int, int);

void F_326AC(void)
{
    int i;

    for (i = 0; i <= 80; i++) {
        D_300144[i] = -1;
        D_300288[i] = 0;
        D_300000[i] = 0;
    }
    D_580C38 = &D_798000;
    F_33590();
    F_341EC();
    if (D_580C18 == 1)
        draw_text("ONE PROCESSOR DETECTED", D_30EDCC, 4, 3, 0, 0);
    else if (D_580C18 == 2)
        draw_text("TWO PROCESSORS DETECTED", D_30EDCC, 4, 3, 0, 0);
    else
        draw_text("INVALID CONFIG DETECTED", D_30EDCC, 4, 3, 0, 0);
    F_32448();
    F_32208();
    F_348E8();
}
