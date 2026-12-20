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

extern unsigned int D_71B200;
extern float D_581468, D_58146C, D_581470;
extern int D_115754, D_115758, D_11575C, D_115760;
extern Pad D_3179CC;
extern int *D_FFDE0000;                 /* number of pictures */
extern Picture D_FFDE0004[];
extern int D_FFDE0008[][2];              /* the same table from its first palette number on */
extern short D_3131CC[];
extern unsigned short D_30EDCC[];
extern Player *D_7511C, *D_75120;
extern unsigned char D_580CB8, D_580CBA, D_580CE0, D_580CE8;
extern short D_580CC2, D_580CD2;
extern Vec3 D_317A04, D_317A10;
extern unsigned char D_58FD9F;
extern Fn D_8D118[];
extern Fn D_58FD90;

/* the lights in use ... */
extern unsigned short D_5813F4, D_5813F6;
extern float D_5810FC, D_581100, D_581104, D_581108, D_581134, D_58114C, D_581150, D_581154, D_581158;
extern int D_581140, D_581144, D_581148;
extern int D_5810C0;
/* ... their copy ... */
extern unsigned short D_580CD0, D_580CC8;
extern float D_580CB4, D_580CBC, D_580CC4, D_580CCC, D_580CD8, D_580CDC, D_580CE4, D_580CEC, D_580CF0;
extern unsigned char D_580CD4, D_580CC0, D_580CBB;
/* ... and the values set in the test menu */
extern int D_580EC0, D_580EC4, D_580EC8, D_580ECC, D_580ED0, D_580ED4, D_580ED8, D_580EDC;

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

int D_274A30 = 0;
int D_274A34 = 0;
int D_274A38 = 0;
int D_274A3C = 0;

/* Opens the windows TEXTURE_TEST and VROM_TEXTURE_TEST: a model shows the texture. */
void texture_test_open(void)
{
    D_71B200 |= 0x8000;
    D_581468 = 0.0f;
    D_58146C = -4.0f;
    D_581470 = -12.0f;
}

/* The entry send_texture of the window TEXTURE_TEST. */
void send_texture(void)
{
    texture_load(D_115758, 0, 0, D_11575C);
}

/* The entry send_vrom_texture of the window VROM_TEXTURE_TEST. */
int send_vrom_texture(void)
{
    return texture_send_vrom(D_115758, D_11575C, D_115754);
}

/* Sets the window cell_info back to the first characters. */
void cell_info_reset(void)
{
    D_274A30 = 0;
}

/* Scrolls through the characters with the stick. */
void cell_test_step(void)
{
    int v = D_3179CC.held;

    if (v & 0xF0)
        return;
    if (v & 0x200)
        D_274A30++;
    if (v & 0x100)
        D_274A30--;
}

/* Character viewer: 16 characters a line, each line headed by its first number. */
void cell_test_draw(Window *p)
{
    char buf[16];
    int n = D_274A30 << 4;
    unsigned short *dst, *q;
    int i, j, pos;

    pos = (p->y + 2) * 64 + 1;
    pos += p->x;
    dst = &D_30EDCC[pos];
    for (i = 0; i < p->h; i++, dst += 64) {
        sprintf(buf, "%04x", n & 0xFFFF);
        draw_text(buf, D_30EDCC, p->x + 1, p->y + i + 2, 0, 0);
        q = dst + 5;
        for (j = 0; j < 16; j++)
            *q++ = n++;
    }
}

/* Opens the window SCROLL_TEST with the first picture. */
void scroll_test_open(void)
{
    D_274A34 = 0;
    D_274A38 = 0;
    D_274A3C = 0;
    load_tileset(1, 0x200);
}

/* Picture viewer, input: the stick scrolls, with the button held it picks the picture. */
void scroll_test_step(Window *v)
{
    int n, w, h;

    if (!(D_3179CC.held & 0xF0)) {
        if (D_3179CC.held & 0x200)
            D_274A3C++;
        if (D_3179CC.held & 0x100)
            D_274A3C--;
        if (D_3179CC.held & 0x800)
            D_274A38++;
        if (D_3179CC.held & 0x400)
            D_274A38--;
    }
    n = *D_FFDE0000;
    if (D_3179CC.held & 0x20) {
        if (D_3179CC.repeated & 0xF00) {
            if (D_3179CC.repeated & 0x200)
                D_274A34 += 10;
            if (D_3179CC.repeated & 0x100)
                D_274A34 -= 10;
            if (D_3179CC.repeated & 0x800)
                D_274A34--;
            if (D_3179CC.repeated & 0x400)
                D_274A34++;
            if (D_274A34 >= n)
                D_274A34 = 0;
            if (D_274A34 < 0)
                D_274A34 = n - 1;
            load_tileset(D_FFDE0008[D_274A34][0], 0x200);
        }
    }
    w = ((short *)D_FFDE0004[D_274A34].map)[0];
    h = ((short *)D_FFDE0004[D_274A34].map)[1];
    if (D_274A38 < 0)
        D_274A38 = 0;
    if (D_274A3C < 0)
        D_274A3C = 0;
    if (D_274A38 > w - v->w)
        D_274A38 = w - v->w;
    if (D_274A3C > h - v->h)
        D_274A3C = h - v->h;
    if (w < v->w)
        D_274A38 = 0;
    if (h < v->h)
        D_274A3C = 0;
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
    dst = D_30EDCC + pos;
    pal = D_3131CC[D_FFDE0004[D_274A34].set] << 4;
    sprintf(buf, "%02d", D_274A34);
    draw_text(buf, D_30EDCC, p->x + 0x19, p->y + 1, 0, 0);
    src = (unsigned short *)D_FFDE0004[D_274A34].map;
    n = *src++;
    ih = *src++;
    h = ih < p->h ? ih : p->h;
    w = n < p->w ? n : p->w;
    src += D_274A3C * n + D_274A38;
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
    D_580CB8 = D_7511C->chara;
    D_580CE0 = D_7511C->color;
    D_580CC2 = D_7511C->gyang;
    D_317A10.x = D_7511C->pos.x;
    D_317A10.y = D_7511C->pos.y;
    D_317A10.z = D_7511C->pos.z;

    D_580CBA = D_75120->chara;
    D_580CE8 = D_75120->color;
    D_580CD2 = D_75120->gyang;
    D_317A04.x = D_75120->pos.x;
    D_317A04.y = D_75120->pos.y;
    D_317A04.z = D_75120->pos.z;
}

/* Sets a player up again whose character or colour is no longer the remembered one. */
void config_step(void)
{
    if (D_580CB8 != D_7511C->chara || D_580CE0 != D_7511C->color) {
        player_place(0, D_317A10.x, D_317A10.y, D_317A10.z, D_580CC2);
        g = D_7511C;
        g2 = D_75120;
        cur = D_7511C;
        player();
        player_load_textures(0);
    }
    if (D_580CBA != D_75120->chara || D_580CE8 != D_75120->color) {
        player_place(1, D_317A04.x, D_317A04.y, D_317A04.z, D_580CD2);
        g = D_75120;
        g2 = D_7511C;
        cur = D_75120;
        player();
        player_load_textures(1);
    }
    config_note_players();
}

/* The window SAMPLE counts the frames. */
void sample_step(void)
{
    D_274A30++;
}

/* Opens the windows CELL_TEST and SAMPLE: the first characters. */
void cell_test_open(void)
{
    D_274A30 = 0;
}

/* Starts the stage that the window STAGE_TEST shows. */
void stage_test_change(void)
{
    D_58FD90 = D_8D118[D_58FD9F];
    stage_restart();
    stage_start_round();
    load_stage_record();
}

/* Copies the lights in use. */
void stage_test_save_light(void)
{
    D_580CD0 = D_5813F4;
    D_580CC8 = D_5813F6;
    D_580CC4 = D_581100;
    D_580CD8 = D_581104;
    D_580CB4 = D_581108;
    D_580CE4 = D_5810FC;
    D_580CCC = D_581134;
    D_580CD4 = D_581140;
    D_580CC0 = D_581144;
    D_580CBB = D_581148;
    D_580CEC = D_581158;
    D_580CDC = D_58114C;
    D_580CF0 = D_581150;
    D_580CBC = D_581154;
}

/* Puts the copy back. D_5810FC and D_581134 come back swapped: that is how the original has it. */
void stage_test_restore_light(void)
{
    D_5813F4 = D_580CD0;
    D_5813F6 = D_580CC8;
    D_581100 = D_580CC4;
    D_581104 = D_580CD8;
    D_581108 = D_580CB4;
    D_5810FC = D_580CCC;
    D_581134 = D_580CE4;
    D_581140 = D_580CD4;
    D_581144 = D_580CC0;
    D_581148 = D_580CBB;
    D_581158 = D_580CEC;
    D_58114C = D_580CDC;
    D_581150 = D_580CF0;
    D_581154 = D_580CBC;
    D_5810C0 |= D_115760;
}

/* One frame of the window STAGE_TEST: takes over another stage or another light. */
void stage_test_step(void)
{
    set_light_angles(D_5813F4, D_5813F6, 0);
    D_5810C0 |= D_115760;
    stage_test_change();
    draw_light_arrow();
}

/* One frame of the window STAGE_TEST2, which sets the lights itself. */
void stage_test2_step(void)
{
    D_5810FC = (float)D_580EC8 / 255.0f;
    D_581134 = (float)D_580ECC / 255.0f;
    D_581158 = (float)D_580ED0 / 255.0f;
    D_5813F4 = D_580EC0 * 257;
    D_5813F6 = D_580EC4 * 257;
    D_581140 = D_580ED4;
    D_581144 = D_580ED8;
    D_581148 = D_580EDC;
    stage_test_step();
}
