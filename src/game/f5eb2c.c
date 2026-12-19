/* FUNC 0x5EB2C 0x90 */
/* RODATA 0xB1560 */
extern void F_209B8(int *, int, int, int);
extern unsigned char D_279654;
extern int D_5819F8;

extern int D_2794A4[];
extern int D_2794D4[];
extern int D_279504[];
extern int D_279534[];
extern int D_279564[];
extern int D_279594[];
extern int D_2795C4[];
extern int D_2795F4[];

void F_5EB2C(void)
{
    int *tbl[14] = {
        D_2794A4, D_2794D4, D_279504, D_279534,
        D_279564, D_279594, D_2795C4, D_2795F4,
        D_2795C4, D_279594, D_279564, D_279534,
        D_279504, D_2794D4
    };

    F_209B8(tbl[D_279654], 0x2c, 0, 0x18);
    if (D_5819F8 & 3) {
        if (++D_279654 > 13)
            D_279654 = 0;
    }
}
