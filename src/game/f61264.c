/* FUNC 0x61264 0x6C */
extern int D_58FD54;
extern unsigned char D_120557;
extern char D_24D248[], D_242AA8[];
extern void F_3B498(void);
extern int F_3BC18();

/* In mode 0x800: F_3B498, then F_3BC18 with one of two tables by
   D_120557. Written as two calls: the jump optimizer merges their identical
   tails into one, leaving each address built straight into r3 (a ?: or a
   local builds the high half in r9). */
void F_61264(void)
{
    if (D_58FD54 == 0x800) {
        F_3B498();
        if (D_120557 == 0)
            F_3BC18(D_24D248, 0x1d, 8, 0xa, 0);
        else
            F_3BC18(D_242AA8, 0x1d, 8, 0xa, 0);
    }
}
