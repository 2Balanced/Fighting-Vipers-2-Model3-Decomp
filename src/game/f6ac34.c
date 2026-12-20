/* FUNC 0x6AC34 0x424 */
/* RODATA 0xB2508 */
#include "camera.h"

extern Camera *D_7515C;
extern short D_580B78, D_580B7A;
extern float D_580B74;
extern unsigned short D_26941C[], D_269480[], D_2694F4[], D_269518[], D_26953C[], D_269560[], D_269584[];
extern unsigned char D_580B40;
extern unsigned int D_580B64, D_580B68, D_580B6C;
extern int D_58FD54;
extern void draw_picture(int, int, int, int);
extern void draw_tiles();
extern void draw_digit_3x2(short, short, short, short);

/* Two large digits. */
static inline void put2(unsigned char n, short x, short y)
{
    draw_digit_3x2(n / 10, x, y, 0);
    draw_digit_3x2(n % 10, x + 3, y, 0);
}

/* The same without a 0 in front. */
static inline void put2z(unsigned char n, short x, short y)
{
    if (n / 10)
        draw_digit_3x2(n / 10, x, y, 0);
    draw_digit_3x2(n % 10, x + 3, y, 0);
}

/* NAME ENTRY with the place, the time or the wins, and the seconds left. */
void name_entry_draw(void)
{
    unsigned char n = D_580B40 + 1;

    draw_tiles(D_269480, 0x21, 0x12, 0xB, 0);
    switch (n) {
    case 1:
        draw_tiles(D_26953C, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(1, 0x1A, 0xF, 0);
        break;
    case 2:
        draw_tiles(D_2694F4, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(2, 0x1A, 0xF, 0);
        break;
    case 3:
        draw_tiles(D_269518, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(3, 0x1A, 0xF, 0);
        break;
    case 10:
        draw_tiles(D_269560, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(1, 0x17, 0xF, 0);
        draw_digit_3x2(0, 0x1A, 0xF, 0);
        break;
    default:
        draw_tiles(D_269560, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(n, 0x1A, 0xF, 0);
        break;
    }
    if (D_580B64 & 8) {
        if (D_580B6C / 10 != 0)
            draw_digit_3x2(D_580B6C / 10, 0x16, 0x23, 0);
        draw_digit_3x2(D_580B6C % 10, 0x19, 0x23, 0);
        draw_tiles(D_269584, 0x21, 0x1D, 0x23, 0);
    } else {
        draw_tiles(D_26941C, 0x21, 0x13, 0x22, 0);
        put2z(D_580B68 / 3840, 0x15, 0x25);
        draw_picture(0x43, 0x1B, 0x25, 0);
        put2(D_580B68 / 64 % 60, 0x1C, 0x25);
        draw_picture(0x44, 0x22, 0x25, 0);
        put2((D_580B68 & 0x3F) * 100 / 64, 0x23, 0x25);
    }
    put2((D_58FD54 - 0x80) / 64, 4, 4);
}

/* Camera mode NAME ENTRY INIT: gets ready for a turn round the origin. */
void cam_name_init(void)
{
    D_580B78 = 0;
    D_580B7A = 0x80;
    D_580B74 = 15.0f;
    D_7515C->xang = 0;
    D_7515C->yang = 0;
    D_7515C->view_ang = 0x2000;
    D_7515C->pos.x = 0;
    D_7515C->pos.y = 2.0f;
    D_7515C->pos.z = 15.0f;
    D_7515C->cam_mode = 0x23;
}
