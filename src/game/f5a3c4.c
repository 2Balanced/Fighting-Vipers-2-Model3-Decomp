/* FUNC 0x5A3C4 0x694 */
/* RODATA 0xB0FD8 */
/* DATA 0x27963E */
typedef struct {
    char pad0[0x180];
    unsigned char wins[2];         /* 0x180 */
} Book;

extern Book D_11F024;
extern int D_5819F8;
extern unsigned short D_58FD56;
extern unsigned char D_58145A, D_580D7C;
extern signed char D_580D75, D_580D78;
extern const unsigned char D_B30D4[];
extern void F_3BA30(int, int, int, int);
extern void F_3C384(char *, short, short, short);
extern int F_3DD5C(char *, const char *, ...);

unsigned char D_27963E = 0;

void F_5A3C4(void)
{
    unsigned short num[10] = { 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3A, 0x3B, 0x3C };
    unsigned short x[2] = { 2, 0x2A };
    char buf[4];
    unsigned char win[2] = { D_11F024.wins[0], D_11F024.wins[1] };
    int n;
    unsigned short t;

    if (!(D_5819F8 & 0x3F))
        D_27963E = D_27963E == 0;
    switch (D_58145A) {
    case 1:
        n = 0;
        break;
    case 2:
        n = 1;
        break;
    default:
        return;
    }
    t = D_58FD56 >> 6;
    F_3BA30(0x3D, 0x11, 0x21, 0);
    F_3BA30(num[t], 0x1D, 0x27, 0);
    if (D_580D7C == 0) {
        if (D_580D75 == 0x1B) {
            if (D_27963E == 0)
                F_3C384("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else
                F_3C384("FREE PLAY              ", x[n], 0x2D, 4);
        } else if (D_11F024.wins[0] == 0) {
            if (D_27963E == 0)
                F_3C384("INSERT COIN(S)         ", x[n], 0x2D, 4);
            else {
                F_3C384("CREDITS                ", x[n], 0x2D, 4);
                F_3DD5C(buf, "%1d", D_11F024.wins[0]);
                F_3C384(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    F_3C384("/", x[n] + 9, 0x2D, 4);
                    F_3DD5C(buf, "%1d", D_580D78);
                    F_3C384(buf, x[n] + 10, 0x2D, 4);
                }
            }
        } else if (D_11F024.wins[0] < D_580D78) {
            if (D_27963E == 0)
                F_3C384("INSERT MORE COIN(S)    ", x[n], 0x2D, 4);
            else {
                F_3C384("CREDITS                ", x[n], 0x2D, 4);
                F_3DD5C(buf, "%1d", D_11F024.wins[0]);
                F_3C384(buf, x[n] + 8, 0x2D, 4);
                F_3C384("/", x[n] + 9, 0x2D, 4);
                F_3DD5C(buf, "%1d", D_580D78);
                F_3C384(buf, x[n] + 10, 0x2D, 4);
            }
        } else {
            if (D_27963E == 0)
                F_3C384("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else {
                F_3C384("CREDITS                ", x[n], 0x2D, 4);
                F_3DD5C(buf, "%d", D_11F024.wins[0]);
                F_3C384(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    F_3C384("/", x[n] + 9, 0x2D, 4);
                    F_3DD5C(buf, "%1d", D_580D78);
                    F_3C384(buf, x[n] + 10, 0x2D, 4);
                }
            }
        }
    } else {
        if (D_B30D4[D_580D75] == 0x1B) {
            if (D_27963E == 0)
                F_3C384("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else
                F_3C384("FREE PLAY              ", x[n], 0x2D, 4);
        } else if (win[n] == 0) {
            if (D_27963E == 0)
                F_3C384("INSERT COIN(S)         ", x[n], 0x2D, 4);
            else {
                F_3C384("CREDITS                ", x[n], 0x2D, 4);
                F_3DD5C(buf, "%1d", win[n]);
                F_3C384(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    F_3C384("/", x[n] + 9, 0x2D, 4);
                    F_3DD5C(buf, "%1d", D_580D78);
                    F_3C384(buf, x[n] + 10, 0x2D, 4);
                }
            }
        } else if (win[n] < D_580D78) {
            if (D_27963E == 0)
                F_3C384("INSERT MORE COIN(S)    ", x[n], 0x2D, 4);
            else {
                F_3C384("CREDITS                ", x[n], 0x2D, 4);
                F_3DD5C(buf, "%1d", win[n]);
                F_3C384(buf, x[n] + 8, 0x2D, 4);
                F_3C384("/", x[n] + 9, 0x2D, 4);
                F_3DD5C(buf, "%1d", D_580D78);
                F_3C384(buf, x[n] + 10, 0x2D, 4);
            }
        } else {
            if (D_27963E == 0)
                F_3C384("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else {
                F_3C384("CREDITS                ", x[n], 0x2D, 4);
                F_3DD5C(buf, "%d", win[n]);
                F_3C384(buf, x[n] + 8, 0x2D, 4);
                if (D_580D78 > 1) {
                    F_3C384("/", x[n] + 9, 0x2D, 4);
                    F_3DD5C(buf, "%1d", D_580D78);
                    F_3C384(buf, x[n] + 10, 0x2D, 4);
                }
            }
        }
    }
}
