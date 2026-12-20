/* FUNC 0x5ACD4 0x114 */
/* DATA 0x27964C */
extern int D_581438, D_58FD50;
extern unsigned char D_27963B, D_58145B;
extern unsigned char F_5D918(unsigned short, unsigned short);

int D_27964C = 0;

void F_5ACD4(void)
{
    unsigned char n;

    if (D_58FD50 & 0x100000)
        D_27964C = D_581438;
    if (D_27964C != 0) {
        if (D_27964C == 1) {
            if (D_58145B == 1)
                F_5D918(0x92, 0x91);
            else
                F_5D918(0x91, 0x92);
        } else if (D_27963B == 0) {
            if (D_58145B == 1)
                n = F_5D918(0x92, 0x91);
            else
                n = F_5D918(0x91, 0x92);
            if (n == 1)
                D_27963B = 1;
        } else {
            if (D_58145B == 1)
                n = F_5D918(0x98, 0x91);
            else
                n = F_5D918(0x91, 0x98);
            if (n == 1)
                D_27963B = 0;
        }
    }
}
