/* FUNC 0x4F61C 0xC30 */
/* RODATA 0xA22F8 */
/* DATA 0x274A30 */
#include "pad.h"
#include "picture.h"
#include "player.h"
#include "window.h"

/* Test mode viewers (characters, pictures) and the saving and restoring of the lights. One source
   file in the original: stage_test2_step's constants follow scroll_test_draw's string in one
   .rodata pool that is 8-aligned from texture_test_open's first constant at 0xA22F8. */

typedef void (*Fn)(void);

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned int camera_work;
extern float test_model_x, test_model_y, test_model_z;
extern int loc_or_pol_num, tex_num, buf_or_map_num, light_changed_flags;
extern Pad player_pads;
extern int *CROM_PICTURE_COUNT;
extern Picture CROM_PICTURES[];
extern short tileset_places[];
extern unsigned short text_layer[];
extern Player *player0_ptr, *player1_ptr;
extern unsigned char config_chara_1, config_chara_2, config_color_1, config_color_2;
extern short config_yang_1, config_yang_2;
extern Vec3 config_pos_2, config_pos_1;
extern unsigned char stage_no;
extern Fn stage_records[];
extern Fn cur_stage;

/* the lights in use ... */
extern unsigned short light_xang, light_yang;
extern float light_direct, light_dir_x, light_dir_y, light_dir_z, light_ambient, fog_density, fog_atten,
    fog_offset, fog_ambient;
extern int fog_r, fog_g, fog_b;
extern int pmg_flags;
/* ... their copy ... */
extern unsigned short saved_light_xang, saved_light_yang;
extern float saved_light_z, saved_fog_offset, saved_light_x, saved_light_ambient, saved_light_y,
    saved_fog_density, saved_light_direct, saved_fog_ambient, saved_fog_attenuation;
extern unsigned char saved_fog_r, saved_fog_g, saved_fog_b;
/* ... and the values set in the test menu */
extern int vol0, vol1, vol2, vol3, vol4, vol5, vol6, vol7;

extern int sprintf(char *, const char *, ...);
extern void draw_text(char *, unsigned short *, int, int, int, int);
extern void load_tileset();
extern int texture_load(int, int, int, int);
extern int texture_send_vrom(int, int, int);
extern void player_place(signed char, float, float, float, short);
extern void player(void);
extern void player_load_textures(unsigned char);
extern void stage_restart(void), stage_start_round(void), load_stage_record(void), draw_light_arrow(void);
extern void set_light_angles(unsigned short, unsigned short, int);

int cell_test_line = 0;
int scroll_test_no = 0;
int scroll_test_x = 0;
int scroll_test_y = 0;

/* Opens the windows TEXTURE_TEST and VROM_TEXTURE_TEST: a model shows the texture. */
void texture_test_open(void)
{
    camera_work |= 0x8000;
    test_model_x = 0.0f;
    test_model_y = -4.0f;
    test_model_z = -12.0f;
}

/* The entry send_texture of the window TEXTURE_TEST. */
void send_texture(void)
{
    texture_load(tex_num, 0, 0, buf_or_map_num);
}

/* The entry send_vrom_texture of the window VROM_TEXTURE_TEST. */
int send_vrom_texture(void)
{
    return texture_send_vrom(tex_num, buf_or_map_num, loc_or_pol_num);
}

/* Sets the window cell_info back to the first characters. */
void cell_info_reset(void)
{
    cell_test_line = 0;
}

/* Scrolls through the characters with the stick. */
void cell_test_step(void)
{
    int v = player_pads.held;

    if (v & 0xF0)
        return;
    if (v & 0x200)
        cell_test_line++;
    if (v & 0x100)
        cell_test_line--;
}

/* Character viewer: 16 characters a line, each line headed by its first number. */
void cell_test_draw(Window *p)
{
    char buf[16];
    int n = cell_test_line << 4;
    unsigned short *dst, *q;
    int i, j, pos;

    pos = (p->y + 2) * 64 + 1;
    pos += p->x;
    dst = &text_layer[pos];
    for (i = 0; i < p->h; i++, dst += 64) {
        sprintf(buf, "%04x", n & 0xFFFF);
        draw_text(buf, text_layer, p->x + 1, p->y + i + 2, 0, 0);
        q = dst + 5;
        for (j = 0; j < 16; j++)
            *q++ = n++;
    }
}

/* Opens the window SCROLL_TEST with the first picture. */
void scroll_test_open(void)
{
    scroll_test_no = 0;
    scroll_test_x = 0;
    scroll_test_y = 0;
    load_tileset(1, 0x200);
}

/* Picture viewer, input: the stick scrolls, with the button held it picks the picture. The number
   of pictures is taken for a pointer, a slip of the original: the word at that address is so large
   that the list has no end. */
void scroll_test_step(Window *v)
{
    int n, w, h;

    if (!(player_pads.held & 0xF0)) {
        if (player_pads.held & 0x200)
            scroll_test_y++;
        if (player_pads.held & 0x100)
            scroll_test_y--;
        if (player_pads.held & 0x800)
            scroll_test_x++;
        if (player_pads.held & 0x400)
            scroll_test_x--;
    }
    n = *CROM_PICTURE_COUNT;
    if (player_pads.held & 0x20) {
        if (player_pads.repeated & 0xF00) {
            if (player_pads.repeated & 0x200)
                scroll_test_no += 10;
            if (player_pads.repeated & 0x100)
                scroll_test_no -= 10;
            if (player_pads.repeated & 0x800)
                scroll_test_no--;
            if (player_pads.repeated & 0x400)
                scroll_test_no++;
            if (scroll_test_no >= n)
                scroll_test_no = 0;
            if (scroll_test_no < 0)
                scroll_test_no = n - 1;
            load_tileset(*&CROM_PICTURES[scroll_test_no].set, 0x200);
        }
    }
    w = ((short *)CROM_PICTURES[scroll_test_no].map)[0];
    h = ((short *)CROM_PICTURES[scroll_test_no].map)[1];
    if (scroll_test_x < 0)
        scroll_test_x = 0;
    if (scroll_test_y < 0)
        scroll_test_y = 0;
    if (scroll_test_x > w - v->w)
        scroll_test_x = w - v->w;
    if (scroll_test_y > h - v->h)
        scroll_test_y = h - v->h;
    if (w < v->w)
        scroll_test_x = 0;
    if (h < v->h)
        scroll_test_y = 0;
}

/* Picture viewer, output: the part of the picture that fits the window, the rest blank. */
void scroll_test_draw(Window *p)
{
    char buf[16];
    int pos;
    unsigned short *dst;
    int pal;
    unsigned short *src, *s, *d;
    int x, y, w, h, n, ih;

    pos = (p->y + 2) * 64 + 1;
    pos += p->x;
    dst = text_layer + pos;
    pal = tileset_places[CROM_PICTURES[scroll_test_no].set] << 4;
    sprintf(buf, "%02d", scroll_test_no);
    draw_text(buf, text_layer, p->x + 0x19, p->y + 1, 0, 0);
    src = (unsigned short *)CROM_PICTURES[scroll_test_no].map;
    n = *src++;
    ih = *src++;
    h = ih < p->h ? ih : p->h;
    w = n < p->w ? n : p->w;
    src += scroll_test_y * n + scroll_test_x;
    for (y = 0; y < h; y++) {
        d = dst;
        s = src;
        for (x = 0; x < w; x++)
            *d++ = *s++ + pal;
        for (x = 0; x < p->w - w; x++)
            *d++ = 7;
        dst += 64;
        src += n;
    }
    for (y = 0; y < p->h - h; y++) {
        d = dst;
        for (x = 0; x < p->w; x++)
            *d++ = 7;
        dst += 64;
    }
}

/* Remembers both players' character, colour, place and angle. */
void config_note_players(void)
{
    config_chara_1 = player0_ptr->chara;
    config_color_1 = player0_ptr->color;
    config_yang_1 = player0_ptr->gyang;
    config_pos_1.x = player0_ptr->pos.x;
    config_pos_1.y = player0_ptr->pos.y;
    config_pos_1.z = player0_ptr->pos.z;

    config_chara_2 = player1_ptr->chara;
    config_color_2 = player1_ptr->color;
    config_yang_2 = player1_ptr->gyang;
    config_pos_2.x = player1_ptr->pos.x;
    config_pos_2.y = player1_ptr->pos.y;
    config_pos_2.z = player1_ptr->pos.z;
}

/* Sets a player up again whose character or colour is no longer the remembered one. */
void config_step(void)
{
    if (config_chara_1 != player0_ptr->chara || config_color_1 != player0_ptr->color) {
        player_place(0, config_pos_1.x, config_pos_1.y, config_pos_1.z, config_yang_1);
        g = player0_ptr;
        g2 = player1_ptr;
        cur = player0_ptr;
        player();
        player_load_textures(0);
    }
    if (config_chara_2 != player1_ptr->chara || config_color_2 != player1_ptr->color) {
        player_place(1, config_pos_2.x, config_pos_2.y, config_pos_2.z, config_yang_2);
        g = player1_ptr;
        g2 = player0_ptr;
        cur = player1_ptr;
        player();
        player_load_textures(1);
    }
    config_note_players();
}

/* The window SAMPLE counts the frames. */
void sample_step(void)
{
    cell_test_line++;
}

/* Opens the windows CELL_TEST and SAMPLE: the first characters. */
void cell_test_open(void)
{
    cell_test_line = 0;
}

/* Starts the stage that the window STAGE_TEST shows. */
void stage_test_change(void)
{
    cur_stage = stage_records[stage_no];
    stage_restart();
    stage_start_round();
    load_stage_record();
}

/* Copies the lights in use. */
void stage_test_save_light(void)
{
    saved_light_xang = light_xang;
    saved_light_yang = light_yang;
    saved_light_x = light_dir_x;
    saved_light_y = light_dir_y;
    saved_light_z = light_dir_z;
    saved_light_direct = light_direct;
    saved_light_ambient = light_ambient;
    saved_fog_r = fog_r;
    saved_fog_g = fog_g;
    saved_fog_b = fog_b;
    saved_fog_ambient = fog_ambient;
    saved_fog_density = fog_density;
    saved_fog_attenuation = fog_atten;
    saved_fog_offset = fog_offset;
}

/* Puts the copy back. light_direct and light_ambient come back swapped: that is how the
   original has it. */
void stage_test_restore_light(void)
{
    light_xang = saved_light_xang;
    light_yang = saved_light_yang;
    light_dir_x = saved_light_x;
    light_dir_y = saved_light_y;
    light_dir_z = saved_light_z;
    light_direct = saved_light_ambient;
    light_ambient = saved_light_direct;
    fog_r = saved_fog_r;
    fog_g = saved_fog_g;
    fog_b = saved_fog_b;
    fog_ambient = saved_fog_ambient;
    fog_density = saved_fog_density;
    fog_atten = saved_fog_attenuation;
    fog_offset = saved_fog_offset;
    pmg_flags |= light_changed_flags;
}

/* One frame of the window STAGE_TEST: takes over another stage or another light. */
void stage_test_step(void)
{
    set_light_angles(light_xang, light_yang, 0);
    pmg_flags |= light_changed_flags;
    stage_test_change();
    draw_light_arrow();
}

/* One frame of the window STAGE_TEST2, which sets the lights itself. */
void stage_test2_step(void)
{
    light_direct = (float)vol2 / 255.0f;
    light_ambient = (float)vol3 / 255.0f;
    fog_ambient = (float)vol4 / 255.0f;
    light_xang = vol0 * 257;
    light_yang = vol1 * 257;
    fog_r = vol5;
    fog_g = vol6;
    fog_b = vol7;
    stage_test_step();
}
