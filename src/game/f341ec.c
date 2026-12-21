/* FUNC 0x341EC 0x6FC */
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char real3d_processors;
extern int jtag_command_bits, jtag_other_chips, jtag_id_bits, jtag_id_command_0, jtag_id_command_1,
    jtag_id_command_2, jtag_id_command_bits, jtag_id_place;
extern int chip_video[], chip_culling[], chip_polygon[], chip_pixel_0[], D_580C5C[], chip_texture_00[],
    chip_texture_01[], D_580BF0[], D_580C64[], D_580BBC[], chip_pixel_1[], D_580BDC[], chip_texture_10[],
    chip_texture_11[], D_580C10[], D_580C24[], D_580BE4[];
extern unsigned int jtag_zeros[], jtag_mask_none[];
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
    jtag_shift_data(buf, jtag_zeros, jtag_mask_none, 0xC4, 0, 3);
    if (((buf[3] >> 1) & 0xFFFFFFF) == 0x16C4057) {
        real3d_processors = 1;
        jtag_command_bits = 0x2E;
        jtag_other_chips = 9;
        jtag_id_bits = 0xC4;
        jtag_id_command_0 = 0;
        jtag_id_command_1 = 0x631;
        jtag_id_command_2 = 0x8FC63FFF;
        jtag_id_command_bits = 0x2E;
        jtag_id_place = 0;
        chip_video[1] = 0x29;
        chip_culling[1] = 0x24;
        chip_polygon[1] = 0x1F;
        chip_pixel_0[1] = 0x1A;
        D_580C5C[1] = 0x16;
        chip_texture_00[1] = 0x11;
        chip_texture_01[1] = 0xC;
        D_580BF0[1] = 8;
        D_580C64[1] = 4;
        D_580BBC[1] = 0;
        chip_pixel_1[1] = 0x1A;
        D_580BDC[1] = 0x16;
        chip_texture_10[1] = 0x11;
        chip_texture_11[1] = 0xC;
        D_580C10[1] = 8;
        D_580C24[1] = 4;
        D_580BE4[1] = 0;
        chip_video[0] = 9;
        chip_culling[0] = 8;
        chip_polygon[0] = 7;
        chip_pixel_0[0] = 6;
        D_580C5C[0] = 5;
        chip_texture_00[0] = 4;
        chip_texture_01[0] = 3;
        D_580BF0[0] = 2;
        D_580C64[0] = 1;
        D_580BBC[0] = 0;
        chip_pixel_1[0] = 6;
        D_580BDC[0] = 5;
        chip_texture_10[0] = 4;
        chip_texture_11[0] = 3;
        D_580C10[0] = 2;
        D_580C24[0] = 1;
        D_580BE4[0] = 0;
    } else {
        for (i = 1; i <= 6; i++)
            jtag_clock(0, 1);
        jtag_clock(0, 0);
        jtag_shift_data(buf, jtag_zeros, jtag_mask_none, 0x128, 0, 3);
        if ((((buf[7] << 27) | (buf[6] >> 5)) & 0xFFFFFFF) == 0x16C4057) {
            real3d_processors = 2;
            jtag_command_bits = 0x4D;
            jtag_other_chips = 16;
            jtag_id_bits = 0x128;
            jtag_id_command_0 = 0x318;
            jtag_id_command_1 = 0xC7E31FFF;
            jtag_id_command_2 = 0x8FC63FFF;
            jtag_id_command_bits = 0x4D;
            jtag_id_place = 0;
            chip_video[1] = 0x48;
            chip_culling[1] = 0x43;
            chip_polygon[1] = 0x3E;
            chip_pixel_0[1] = 0x39;
            D_580C5C[1] = 0x35;
            chip_texture_00[1] = 0x30;
            chip_texture_01[1] = 0x2B;
            D_580BF0[1] = 0x27;
            D_580C64[1] = 0x23;
            D_580BBC[1] = 0x1F;
            chip_pixel_1[1] = 0x1A;
            D_580BDC[1] = 0x16;
            chip_texture_10[1] = 0x11;
            chip_texture_11[1] = 0xC;
            D_580C10[1] = 8;
            D_580C24[1] = 4;
            D_580BE4[1] = 0;
            chip_video[0] = 16;
            chip_culling[0] = 15;
            chip_polygon[0] = 14;
            chip_pixel_0[0] = 13;
            D_580C5C[0] = 12;
            chip_texture_00[0] = 11;
            chip_texture_01[0] = 10;
            D_580BF0[0] = 9;
            D_580C64[0] = 8;
            D_580BBC[0] = 7;
            chip_pixel_1[0] = 6;
            D_580BDC[0] = 5;
            chip_texture_10[0] = 4;
            chip_texture_11[0] = 3;
            D_580C10[0] = 2;
            D_580C24[0] = 1;
            D_580BE4[0] = 0;
        } else {
            real3d_processors = 0;
            jtag_command_bits = 0x2E;
            jtag_other_chips = 9;
            jtag_id_command_0 = 0;
            jtag_id_command_1 = 0x631;
            jtag_id_command_2 = 0x8FC63FFF;
            jtag_id_command_bits = 0x2E;
            jtag_id_place = 0;
            chip_video[1] = 0x29;
            chip_culling[1] = 0x24;
            chip_polygon[1] = 0x1F;
            chip_pixel_0[1] = 0x1A;
            D_580C5C[1] = 0x16;
            chip_texture_00[1] = 0x11;
            chip_texture_01[1] = 0xC;
            D_580BF0[1] = 8;
            D_580C64[1] = 4;
            D_580BBC[1] = 0;
            chip_pixel_1[1] = 0x1A;
            D_580BDC[1] = 0x16;
            chip_texture_10[1] = 0x11;
            chip_texture_11[1] = 0xC;
            D_580C10[1] = 8;
            D_580C24[1] = 4;
            D_580BE4[1] = 0;
            chip_video[0] = 9;
            chip_culling[0] = 8;
            chip_polygon[0] = 7;
            chip_pixel_0[0] = 6;
            D_580C5C[0] = 5;
            chip_texture_00[0] = 4;
            chip_texture_01[0] = 3;
            D_580BF0[0] = 2;
            D_580C64[0] = 1;
            D_580BBC[0] = 0;
            chip_pixel_1[0] = 6;
            D_580BDC[0] = 5;
            chip_texture_10[0] = 4;
            chip_texture_11[0] = 3;
            D_580C10[0] = 2;
            D_580C24[0] = 1;
            D_580BE4[0] = 0;
        }
    }
    for (i = 1; i <= 6; i++)
        jtag_clock(0, 1);
    jtag_clock(0, 0);
}
