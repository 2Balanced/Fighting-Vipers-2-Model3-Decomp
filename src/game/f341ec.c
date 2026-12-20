/* FUNC 0x341EC 0x6FC */
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char D_580C18;
extern int D_580BD0, D_580BEC, D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48, D_580C54;
extern int D_580C08[], D_580C6C[], D_580BF8[], D_580C00[], D_580C5C[], D_580C1C[], D_580BC8[], D_580BF0[], D_580C64[], D_580BBC[], D_580C2C[], D_580BDC[], D_580BD4[], D_580C3C[], D_580C10[], D_580C24[], D_580BE4[];
extern unsigned int D_300288[], D_300000[];
extern int jtag_clock();
extern void jtag_shift_data();

/* Reads the chips' identification to tell boards with one and with two processors apart, and notes
   each chip's place in the chain. */
void jtag_find_chips(void)
{
    unsigned int buf[10];
    unsigned int i;

    for (i = 1; i <= 6; i++)
        jtag_clock(0, 1);
    jtag_clock(0, 0);
    jtag_shift_data(buf, D_300288, D_300000, 0xC4, 0, 3);
    if (((buf[3] >> 1) & 0xFFFFFFF) == 0x16C4057) {
        D_580C18 = 1;
        D_580BD0 = 0x2E;
        D_580BEC = 9;
        D_580C4C = 0xC4;
        D_580BC4 = 0;
        D_580C50 = 0x631;
        D_580C44 = 0x8FC63FFF;
        D_580C48 = 0x2E;
        D_580C54 = 0;
        D_580C08[1] = 0x29;
        D_580C6C[1] = 0x24;
        D_580BF8[1] = 0x1F;
        D_580C00[1] = 0x1A;
        D_580C5C[1] = 0x16;
        D_580C1C[1] = 0x11;
        D_580BC8[1] = 0xC;
        D_580BF0[1] = 8;
        D_580C64[1] = 4;
        D_580BBC[1] = 0;
        D_580C2C[1] = 0x1A;
        D_580BDC[1] = 0x16;
        D_580BD4[1] = 0x11;
        D_580C3C[1] = 0xC;
        D_580C10[1] = 8;
        D_580C24[1] = 4;
        D_580BE4[1] = 0;
        D_580C08[0] = 9;
        D_580C6C[0] = 8;
        D_580BF8[0] = 7;
        D_580C00[0] = 6;
        D_580C5C[0] = 5;
        D_580C1C[0] = 4;
        D_580BC8[0] = 3;
        D_580BF0[0] = 2;
        D_580C64[0] = 1;
        D_580BBC[0] = 0;
        D_580C2C[0] = 6;
        D_580BDC[0] = 5;
        D_580BD4[0] = 4;
        D_580C3C[0] = 3;
        D_580C10[0] = 2;
        D_580C24[0] = 1;
        D_580BE4[0] = 0;
    } else {
        for (i = 1; i <= 6; i++)
            jtag_clock(0, 1);
        jtag_clock(0, 0);
        jtag_shift_data(buf, D_300288, D_300000, 0x128, 0, 3);
        if ((((buf[7] << 27) | (buf[6] >> 5)) & 0xFFFFFFF) == 0x16C4057) {
            D_580C18 = 2;
            D_580BD0 = 0x4D;
            D_580BEC = 16;
            D_580C4C = 0x128;
            D_580BC4 = 0x318;
            D_580C50 = 0xC7E31FFF;
            D_580C44 = 0x8FC63FFF;
            D_580C48 = 0x4D;
            D_580C54 = 0;
            D_580C08[1] = 0x48;
            D_580C6C[1] = 0x43;
            D_580BF8[1] = 0x3E;
            D_580C00[1] = 0x39;
            D_580C5C[1] = 0x35;
            D_580C1C[1] = 0x30;
            D_580BC8[1] = 0x2B;
            D_580BF0[1] = 0x27;
            D_580C64[1] = 0x23;
            D_580BBC[1] = 0x1F;
            D_580C2C[1] = 0x1A;
            D_580BDC[1] = 0x16;
            D_580BD4[1] = 0x11;
            D_580C3C[1] = 0xC;
            D_580C10[1] = 8;
            D_580C24[1] = 4;
            D_580BE4[1] = 0;
            D_580C08[0] = 16;
            D_580C6C[0] = 15;
            D_580BF8[0] = 14;
            D_580C00[0] = 13;
            D_580C5C[0] = 12;
            D_580C1C[0] = 11;
            D_580BC8[0] = 10;
            D_580BF0[0] = 9;
            D_580C64[0] = 8;
            D_580BBC[0] = 7;
            D_580C2C[0] = 6;
            D_580BDC[0] = 5;
            D_580BD4[0] = 4;
            D_580C3C[0] = 3;
            D_580C10[0] = 2;
            D_580C24[0] = 1;
            D_580BE4[0] = 0;
        } else {
            D_580C18 = 0;
            D_580BD0 = 0x2E;
            D_580BEC = 9;
            D_580BC4 = 0;
            D_580C50 = 0x631;
            D_580C44 = 0x8FC63FFF;
            D_580C48 = 0x2E;
            D_580C54 = 0;
            D_580C08[1] = 0x29;
            D_580C6C[1] = 0x24;
            D_580BF8[1] = 0x1F;
            D_580C00[1] = 0x1A;
            D_580C5C[1] = 0x16;
            D_580C1C[1] = 0x11;
            D_580BC8[1] = 0xC;
            D_580BF0[1] = 8;
            D_580C64[1] = 4;
            D_580BBC[1] = 0;
            D_580C2C[1] = 0x1A;
            D_580BDC[1] = 0x16;
            D_580BD4[1] = 0x11;
            D_580C3C[1] = 0xC;
            D_580C10[1] = 8;
            D_580C24[1] = 4;
            D_580BE4[1] = 0;
            D_580C08[0] = 9;
            D_580C6C[0] = 8;
            D_580BF8[0] = 7;
            D_580C00[0] = 6;
            D_580C5C[0] = 5;
            D_580C1C[0] = 4;
            D_580BC8[0] = 3;
            D_580BF0[0] = 2;
            D_580C64[0] = 1;
            D_580BBC[0] = 0;
            D_580C2C[0] = 6;
            D_580BDC[0] = 5;
            D_580BD4[0] = 4;
            D_580C3C[0] = 3;
            D_580C10[0] = 2;
            D_580C24[0] = 1;
            D_580BE4[0] = 0;
        }
    }
    for (i = 1; i <= 6; i++)
        jtag_clock(0, 1);
    jtag_clock(0, 0);
}
