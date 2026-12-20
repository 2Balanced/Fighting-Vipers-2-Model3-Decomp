/* FUNC 0x60DB8 0xD4 */
#include "book.h"

extern unsigned char D_58FDB3;
extern Settings D_120520;
extern int D_580A28;

/* The next page of the attract mode, and how long it stays: ranking, survival mode, super K.O. */
void adv_next_page(void)
{
    D_58FDB3 = (D_58FDB3 + 1) & 3;
    switch (D_58FDB3) {
    case 0:
        if (D_120520.survival)
            D_580A28 = 0x800;
        else if (D_120520.super_ko)
            D_580A28 = 0x800;
        else
            D_580A28 = 0xA00;
        break;
    case 1:
        if (D_120520.survival)
            D_580A28 = 0xDC0;
        else
            D_580A28 = 0xA00;
        break;
    case 2:
        if (D_120520.super_ko)
            D_580A28 = 0x800;
        else if (D_120520.survival)
            D_580A28 = 0x800;
        else
            D_580A28 = 0xA00;
        break;
    case 3:
        if (D_120520.survival)
            D_580A28 = 0xDC0;
        else
            D_580A28 = 0xA00;
        break;
    }
}
