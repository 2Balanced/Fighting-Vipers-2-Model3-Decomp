/* FUNC 0x6AC34 0x424 */
/* RODATA 0xB2508 */
#include "camera.h"

extern Camera *camera_ptr;
extern short name_cam_angle, name_cam_step;
extern float name_cam_distance;
extern unsigned short tiles_clear_time[], tiles_name_entry[], tiles_place_nd[], tiles_place_rd[],
    tiles_place_st[], tiles_place_th[], tiles_wins[];
extern unsigned char ranking_place;
extern unsigned int ranking_entries, ranking_time, ranking_wins;
extern int mode_timer;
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
    unsigned char n = ranking_place + 1;

    draw_tiles(tiles_name_entry, 0x21, 0x12, 0xB, 0);
    switch (n) {
    case 1:
        draw_tiles(tiles_place_st, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(1, 0x1A, 0xF, 0);
        break;
    case 2:
        draw_tiles(tiles_place_nd, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(2, 0x1A, 0xF, 0);
        break;
    case 3:
        draw_tiles(tiles_place_rd, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(3, 0x1A, 0xF, 0);
        break;
    case 10:
        draw_tiles(tiles_place_th, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(1, 0x17, 0xF, 0);
        draw_digit_3x2(0, 0x1A, 0xF, 0);
        break;
    default:
        draw_tiles(tiles_place_th, 0x21, 0x1E, 0xF, 0);
        draw_digit_3x2(n, 0x1A, 0xF, 0);
        break;
    }
    if (ranking_entries & 8) {
        if (ranking_wins / 10 != 0)
            draw_digit_3x2(ranking_wins / 10, 0x16, 0x23, 0);
        draw_digit_3x2(ranking_wins % 10, 0x19, 0x23, 0);
        draw_tiles(tiles_wins, 0x21, 0x1D, 0x23, 0);
    } else {
        draw_tiles(tiles_clear_time, 0x21, 0x13, 0x22, 0);
        put2z(ranking_time / 3840, 0x15, 0x25);
        draw_picture(0x43, 0x1B, 0x25, 0);
        put2(ranking_time / 64 % 60, 0x1C, 0x25);
        draw_picture(0x44, 0x22, 0x25, 0);
        put2((ranking_time & 0x3F) * 100 / 64, 0x23, 0x25);
    }
    put2((mode_timer - 0x80) / 64, 4, 4);
}

/* Camera mode NAME ENTRY INIT: gets ready for a turn round the origin. */
void cam_name_init(void)
{
    name_cam_angle = 0;
    name_cam_step = 0x80;
    name_cam_distance = 15.0f;
    camera_ptr->xang = 0;
    camera_ptr->yang = 0;
    camera_ptr->view_ang = 0x2000;
    camera_ptr->pos.x = 0;
    camera_ptr->pos.y = 2.0f;
    camera_ptr->pos.z = 15.0f;
    camera_ptr->cam_mode = 0x23;
}
