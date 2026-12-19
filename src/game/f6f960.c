/* FUNC 0x6F960 0x18C */
/* RODATA 0xB3F74 */
typedef struct {
    signed char x, y;
    char pad[2];
    char *s;
} Msg;

extern const Msg D_B3EA0[];
extern unsigned char D_30EDCC[];
extern char D_2928B4[];
extern unsigned char D_580B84, D_58FD9B;
extern signed char D_580B85;
extern int D_580EB4;
extern void F_3B498(void), F_20EC0(void);
extern void F_20408(char *, unsigned char *, int, int, int, int);

void F_6F960(void)
{
    unsigned char i;

    F_3B498();
    if (D_580B84 != 0) {
        F_20408("COMPLETED", D_30EDCC, 0x19, 0x16, 0, 0);
        if (D_580B84 == 1)
            D_58FD9B = 0;
        D_580B84--;
        return;
    }
    for (i = 0; i < 5; i++)
        F_20408(D_B3EA0[i].s, D_30EDCC, D_B3EA0[i].x, D_B3EA0[i].y, 0, 0);
    if (D_580EB4 & 0x40F6F608)
        D_580B85 ^= 1;
    F_20408(D_2928B4, D_30EDCC, 0x14, D_B3EA0[D_580B85 + 1].y, 0, 0);
    if (D_580EB4 & 0x80010104) {
        if (D_580B85 != 0)
            D_58FD9B = 0;
        else {
            F_20EC0();
            D_580B84 = 0x40;
        }
    }
}
