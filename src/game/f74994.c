/* FUNC 0x74994 0x1EC */
/* DATA 0x293A9D */
extern unsigned char D_293A9C;
extern int D_581438;
extern unsigned char D_58145B, D_581453, D_581457;
extern int F_74778(void);
extern void F_74750(int);
extern void F_748D4(int, int);
extern void F_747AC(int), F_74890(int), F_74808(int);

unsigned char D_293A9D = 0;

void F_74994(void)
{
    if (D_293A9C == 0)
        return;
    switch (D_293A9C) {
    case 1:
        F_74778();
        break;
    case 2:
        if (D_581438 == 0) {
            F_74750(0xA2);
            F_74750(0xAA);
        } else if (D_58145B == 1) {
            F_748D4(0, D_581438);
            F_74750(0xAA);
        } else {
            F_748D4(1, D_581438);
            F_74750(0xA2);
        }
        break;
    case 3:
        if (D_581453 == 0)
            F_74750(0x91);
        else if (D_581453 == 1)
            F_74750(0x99);
        break;
    case 4:
        F_747AC(2);
        if (D_293A9D == 0) {
            F_74750(0xF2);
            F_74750(0xF9);
        } else {
            F_74750(0xF0);
            F_74750(0xFA);
        }
        D_293A9D = D_293A9D == 0;
        break;
    case 5:
        F_74890(2);
        break;
    case 6:
        F_747AC(2);
        break;
    case 7:
        F_74808(2);
        break;
    case 8:
        F_74808(2);
        if (D_581457 == 0)
            F_74750(0x91);
        else if (D_581457 == 1)
            F_74750(0x99);
        if (D_581438 == 0) {
            F_74750(0xA2);
            F_74750(0xAA);
        } else if (D_58145B == 1) {
            F_748D4(0, D_581438);
            F_74750(0xAA);
        } else {
            F_748D4(1, D_581438);
            F_74750(0xA2);
        }
        break;
    }
    D_293A9C = 0;
}
