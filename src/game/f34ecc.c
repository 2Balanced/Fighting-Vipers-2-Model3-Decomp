/* FUNC 0x34ECC 0x1C4 */
/* RODATA 0xA08A4 */
/* DATA 0x274248 */
extern int D_580C00[], D_580C2C[];
extern int D_580C1C[], D_580BC8[], D_580BD4[], D_580C3C[];
extern int D_580BEC;
extern int D_1104AC, D_1104B0, D_1104B4, D_1104B8;
extern int next_test_value(char *, char *);
extern void F_355CC(void), F_356DC(int), F_35BE0(int);
extern void F_36100(int *, int), F_36750(int *, int);
extern void F_37218(int, int, int, int, int, int, int, int, int, int *, int, int);

/* The menu of the memory tests, ended by 0. */
char *D_274248[] = {
    "Check Culling Memory", "Check Polygon Memory", "Check Polygon FIFO",
    "Check Depth Buffer Memory 0", "Check Depth Buffer Memory 1", "Check Video Memory 0",
    "Check Video Memory 1", "Check Texture Memory 00", "Check Texture Memory 01",
    "Check Texture Memory 10", "Check Texture Memory 11", 0,
};

void F_34ECC(void)
{
    for (;;) {
        switch (next_test_value("Memory Test Menu", D_274248)) {
        case 0:
            F_355CC();
            break;
        case 1:
            F_356DC(0);
            break;
        case 2:
            F_35BE0(0);
            break;
        case 3:
            F_36100(D_580C00, 0);
            break;
        case 4:
            F_36100(D_580C2C, 0);
            break;
        case 5:
            F_36750(D_580C00, 0);
            break;
        case 6:
            F_36750(D_580C2C, 0);
            break;
        case 7:
            F_37218(0x80, D_580BEC + 0x18, 0, 0, 0xA, D_580BEC + 0x40, 0, 0, 0xB, D_580C1C, D_1104AC, 0);
            break;
        case 8:
            F_37218(0x80, D_580BEC + 0x18, 0, 0, 0xA, D_580BEC + 0x40, 0, 0, 0xB, D_580BC8, D_1104B0, 0);
            break;
        case 9:
            F_37218(0x80, D_580BEC + 0x18, 0, 0, 0xA, D_580BEC + 0x40, 0, 0, 0xB, D_580BD4, D_1104B4, 0);
            break;
        case 10:
            F_37218(0x80, D_580BEC + 0x18, 0, 0, 0xA, D_580BEC + 0x40, 0, 0, 0xB, D_580C3C, D_1104B8, 0);
            break;
        default:
            return;
        }
    }
}
