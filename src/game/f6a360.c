/* FUNC 0x6A360 0x46C */
/* DATA 0x279BFC */
#include "letter.h"
#include "pad.h"

extern const Letter D_B22B0[];
extern signed char D_580B48, D_580B49, D_580B4C[];
extern unsigned char D_58145A, D_5818F5;
extern Pad D_3179CC[];
extern int D_580B64, D_58FD54;
extern void clear_layers_0_1(void), name_entry_draw(void), name_entry_done(void);
extern void draw_tiles();

extern unsigned short D_19E218[];
extern unsigned short D_19E26C[];

unsigned short *D_279BFC[] = {D_19E218, D_19E26C};

/* Chooses the letters with the stick and draws them. */
void name_entry_input(void)
{
    int pad = D_58145A != 1;
    int lo = 0, hi = 0, b;

    D_580B49 = 0;
    if (D_3179CC[pad].repeated & 0x400)
        D_580B49 = 1;
    else if (D_3179CC[pad].repeated & 0x800)
        D_580B49 = -1;
    if (D_580B49 != 0)
        D_580B4C[D_580B48] += D_580B49;
    switch (D_580B48) {
    case 0:
        lo = 0;
        hi = 0x28;
        break;
    case 1:
    case 2:
        lo = 0;
        hi = 0x29;
        break;
    case 3:
        lo = 0;
        hi = 1;
        break;
    }
    if (D_580B4C[D_580B48] < lo)
        D_580B4C[D_580B48] = hi;
    if (D_580B4C[D_580B48] > hi)
        D_580B4C[D_580B48] = lo;
    clear_layers_0_1();
    name_entry_draw();
    switch (D_580B48) {
    case 0:
        draw_tiles(D_B22B0[D_580B4C[0]].large, 0xA, 5, 0x12, 0);
        break;
    case 1:
        draw_tiles(D_B22B0[D_580B4C[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(D_B22B0[D_580B4C[1]].large, 0xA, 0x15, 0x12, 0);
        break;
    case 2:
        draw_tiles(D_B22B0[D_580B4C[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(D_B22B0[D_580B4C[1]].small, 0x15, 0x15, 0x12, 0);
        draw_tiles(D_B22B0[D_580B4C[2]].large, 0xA, 0x25, 0x12, 0);
        break;
    case 3:
        draw_tiles(D_B22B0[D_580B4C[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(D_B22B0[D_580B4C[1]].small, 0x15, 0x15, 0x12, 0);
        draw_tiles(D_B22B0[D_580B4C[2]].small, 0x15, 0x25, 0x12, 0);
        draw_tiles(D_279BFC[D_580B4C[3]], 0xA, 0x35, 0x16, 0);
        break;
    }
    b = D_3179CC[pad].pressed;
    if (b & 0xE0) {
        if (D_580B48 == 3) {
            if (D_580B4C[D_580B48] == 0) {
                name_entry_done();
                return;
            }
            D_580B48 = 2;
        } else {
            switch (D_B22B0[D_580B4C[D_580B48]].letter) {
            case 0x40:
                name_entry_done();
                return;
            case 0x3C:
                D_580B48--;
                break;
            default:
                D_580B48++;
                D_580B4C[D_580B48] = D_580B4C[D_580B48 - 1];
                if (D_580B48 == 3)
                    D_580B4C[3] = 0;
                break;
            }
        }
        if (!(D_580B64 & 8))
            D_5818F5 = 3;
    } else if (b & 0x10) {
        if (D_580B48 > 0)
            D_580B48--;
    }
    if (D_58FD54 == 0x80)
        name_entry_done();
}
