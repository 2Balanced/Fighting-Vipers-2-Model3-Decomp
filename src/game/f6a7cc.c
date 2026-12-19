/* FUNC 0x6A7CC 0x158 */
typedef struct {
    int w0;                        /* 0x0 */
    unsigned short *s;             /* 0x4 */
    int w8;                        /* 0x8 */
} Ent;                             /* 0xC */

extern Ent D_B22B0[];
extern unsigned short D_21727C[], D_2195CC[], D_215800[];
extern unsigned char D_580B42;
extern signed char D_580B48, D_580B4C, D_580B4D, D_580B4E;
extern void F_3BC18();

void F_6A7CC(void)
{
    if (D_580B42 != 0) {
        F_3BC18(D_21727C, 0x15, 5, 0x12, 0);
        F_3BC18(D_2195CC, 0x15, 0x15, 0x12, 0);
        F_3BC18(D_215800, 0x15, 0x25, 0x12, 0);
    } else {
        switch (D_580B48) {
        case 2:
            F_3BC18(D_B22B0[D_580B4E].s, 0x15, 0x25, 0x12, 0);
        case 1:
            F_3BC18(D_B22B0[D_580B4D].s, 0x15, 0x15, 0x12, 0);
        case 0:
            F_3BC18(D_B22B0[D_580B4C].s, 0x15, 5, 0x12, 0);
        }
    }
}
