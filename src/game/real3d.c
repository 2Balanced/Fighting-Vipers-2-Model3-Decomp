/* FUNC 0x32208 0xBB8 */
/* RODATA 0x92D34 */

/* The Real3D graphics board: reset, video mode, gamma, loading */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int jtag_other_chips, video_mode_bits, jtag_mask_all[81], TILE_REGS[], jtag_mask_none[81];
extern int jtag_zeros[81], *scan_errors, config_flags, chip_texture_01[], chip_texture_10[];
extern int chip_polygon[], chip_pixel_0[], chip_texture_00[], chip_pixel_1[], chip_texture_11[];
extern int chip_video[], dma_buffer[];
extern const unsigned char brightness_curve[];
extern unsigned char real3d_processors;
extern short text_layer[];
extern char chip_culling[];

extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();
extern void wait_vblank(void);
extern void jtag_reset(void);
extern void irq_off(void);
extern void irq_on(void);
extern void wait_ticks();
extern void real3d_config_write(int, int, int);
extern void jtag_init(void);
extern void jtag_find_chips(void);
extern void jtag_check_chips(void);
extern void draw_text(char *, short *, int, int, int, int);
extern int real3d_send_memory_layout(int, int, int, int);
extern void real3d_flush(int);
extern int database_load_nodes(int);
extern int database_load_tables(int);
extern void real3d_send(int, int *, int);

void real3d_loading_on(void);
void real3d_table_load_default(void);

/* Sends the brightness curve brightness_curve to the video chip, the same for red, green
   and blue. */
void gamma_load_default(void)
{
    int buf[2];
    int b[2];
    unsigned int i;

    jtag_mode_word(0x77, 0x100, chip_video);
    b[0] = 0x100;
    jtag_scan(buf, b, jtag_mask_all, jtag_other_chips + 9, 0, 0, 0x10, 5, chip_video);
    for (i = 0; i < 256; i++) {
        b[0] = (brightness_curve[i] << 16) | (brightness_curve[i] << 8) | brightness_curve[i];
        jtag_scan(buf, b, jtag_mask_all, jtag_other_chips + 0x18, 0, 0, 0xF, 5, chip_video);
    }
    jtag_mode_word(0x77, video_mode_bits | 0x4000000, chip_video);
}

/* Sends 256 colours to the video chip's brightness table. */
void gamma_load(int *p)
{
    int d[2], s[2];
    unsigned int i;

    jtag_mode_word(0x77, 0x100, chip_video);
    s[0] = 0x100;
    jtag_scan(d, s, jtag_mask_all, jtag_other_chips + 9, 0, 0, 0x10, 5, chip_video);
    for (i = 0; i < 256; i++, p++) {
        s[0] = *p;
        jtag_scan(d, s, jtag_mask_all, jtag_other_chips + 0x18, 0, 0, 0xF, 5, chip_video);
    }
    jtag_mode_word(0x77, video_mode_bits | 0x4000000, chip_video);
}

/* Takes the graphics chips through a reset. */
void real3d_reset(void)
{
    int src[4];
    int dst[2];
    int one[2];

    one[1] = 0;
    one[0] = 1;
    src[1] = 0;
    src[0] = 1;
    jtag_scan(dst, src, one, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_video);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    jtag_reset();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    irq_off();
    src[0] = 0x4000000;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_video);
    TILE_REGS[3] = 0x3000000;
    wait_ticks(0xD4347);
    real3d_config_write(4, 2, 0x42);
    real3d_config_write(0x10, 4, 0x80000000);
    wait_ticks(0xD4347);
    real3d_config_write(4, 2, 0x42);
    real3d_config_write(0x10, 4, 0x80000000);
    irq_on();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    src[0] = 0;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x19, 0, 0, 0xA, 5, chip_culling);
    src[1] = 0;
    src[2] = 0;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x62, 0, 0, 0xB, 5, chip_culling);
    wait_vblank();
    wait_vblank();
}

/* Writes x to the mode word of the video chip. */
void real3d_set_video_mode(int x)
{
    int out[2];
    int v[1];

    v[0] = x | 0x4000000;
    jtag_scan(out, v, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, &chip_video);
}

/* Finds the graphics chips, shows how many processors the board has and resets them. */
void real3d_init(void)
{
    int i;

    for (i = 0; i <= 80; i++) {
        jtag_mask_all[i] = -1;
        jtag_zeros[i] = 0;
        jtag_mask_none[i] = 0;
    }
    scan_errors = &dma_buffer;
    jtag_init();
    jtag_find_chips();
    if (real3d_processors == 1)
        draw_text("ONE PROCESSOR DETECTED", text_layer, 4, 3, 0, 0);
    else if (real3d_processors == 2)
        draw_text("TWO PROCESSORS DETECTED", text_layer, 4, 3, 0, 0);
    else
        draw_text("INVALID CONFIG DETECTED", text_layer, 4, 3, 0, 0);
#ifdef FVIPERS2O
    gamma_load_default();
    real3d_reset();
#else
    real3d_reset();
    gamma_load_default();
#endif
    jtag_check_chips();
}

/* Switches the graphics chips on one after the other and loads the models at x. */
void real3d_start(int x)
{
    int src[82];
    int dst[82];

    wait_vblank();
    real3d_config_write(4, 2, 0x42);
    real3d_config_write(0x10, 4, 0x80000000);
    wait_vblank();
    src[0] = 0xC;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
    src[0] = 0;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_polygon);
    src[0] = 1;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_pixel_0);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_pixel_1);
    src[0] = 1;
    if (config_flags & 0x200)
        src[0] = 0x40001;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_00);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_01);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_10);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_11);
    video_mode_bits = src[0] = 0x4000008;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_video);
    wait_vblank();
    wait_vblank();
#ifdef FVIPERS2O
    real3d_send_memory_layout(2, 0x5FFC, 4, 0x18000);
#else
    real3d_send_memory_layout(2, 0x7FFC, 4, 0x20000);
#endif
    wait_vblank();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    database_load_nodes(x);
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    database_load_tables(x);
    real3d_flush(2);
    wait_vblank();
    database_load_tables(x);
    real3d_flush(2);
    wait_vblank();
    real3d_loading_on();
    real3d_table_load_default();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
}

/* Puts the culling chip into the mode in which models and textures are loaded. */
void real3d_loading_on(void)
{
    int a[0x54];
    int b[0x54];
    int c[0x54];

    a[0] = 4;
    c[0] = 0xC;
    jtag_scan(b, a, c, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
}

/* Ends the mode for loading models and textures and waits five frames. */
void real3d_loading_off(void)
{
    int a[0x54];
    int b[0x54];
    int c[0x54];

    a[0] = 0;
    c[0] = 0xC;
    jtag_scan(b, a, c, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
}

/* Ends the mode for loading models and textures without waiting. Nothing calls it. */
void real3d_loading_off_now(void)
{
    int a[0x54];
    int b[0x54];
#ifndef FVIPERS2O
    int c[0x54];
#endif

    a[0] = 0;
#ifdef FVIPERS2O
    jtag_scan(b, a, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
#else
    c[0] = 0xC;
    jtag_scan(b, a, c, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
#endif
}

/* The entry load_dbase_ of the debug windows: ends the loading mode. */
void load_dbase(void)
{
    int a[0x54];
    int b[0x54];
    int c[0x54];

    a[0] = 0;
    c[0] = 0xC;
    jtag_scan(b, a, c, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
}

/* Sends a table of 256 numbers to the graphics board, by the way the textures go and with their
   heading (texture_send): a length, then the place, here 0x80000000, which no texture has. The
   numbers are four rows of 64: 0 to 252 in steps of 4, the same again, and twice 252 down to 0.
   real3d_start calls it once. What the board uses the table for is not known. */
void real3d_table_load_default(void)
{
    int *p;
    int i, j;

    dma_buffer[0] = 0x80c;
    p = dma_buffer;
    p[1] = 0x80000000;
    for (i = 0; i < 128; i++)
        dma_buffer[i + 2] = (unsigned char)(i * 4);
    for (j = 128; j < 256; j++)
        dma_buffer[j + 2] = (unsigned char)((0x7F - j) * 4);
    real3d_send(0x94000000, dma_buffer, 0x102);
}

/* Sends row a of the same table: 64 numbers from src. Nothing calls it. */
void real3d_table_load_row(unsigned int a, unsigned char *src)
{
    int *p;
    int i;

    dma_buffer[0] = 0x20c;
    p = dma_buffer;
    p[1] = (a << 6) + 0x80000000;
    for (i = 0; i < 64; i++)
        dma_buffer[i + 2] = src[i];
    real3d_send(0x94000000, dma_buffer, 0x42);
}
